// ═══════════════════════════════════════════════════════════════════
// FILE:     watch_screen.dart
// LAYER:    features / watch / presentation
// PURPOSE:  Native YouTube watch screen — extracts a stream URL via
//           youtube_explode_dart, plays it with media_kit, and wires up
//           PiP + lockscreen MediaSession.
//
// PiP STRATEGY (fixes the half-white / half-black bug):
//   1. We keep a GlobalKey on the Video widget so we can compute its
//      on-screen Rect and forward it to MainActivity via
//      PipHelper.setVideoBounds. Android uses this as `sourceRectHint`
//      so the PiP frame crops from the actual video region — not the
//      whole scaffold (which is what produced the white half).
//   2. The aspect ratio is computed from the chosen stream's
//      resolution, not hardcoded 16:9 — Shorts (9:16) PiP correctly too.
//   3. The Scaffold background is forced black on this screen so any
//      residual chrome behind the Video is black, never white.
//
// AUDIO_SERVICE STRATEGY:
//   The shared VistreamAudioHandler is bound to this Player while the
//   screen is alive. media_kit Streams update PlaybackState + MediaItem
//   so the notification/lockscreen UI reflects current playback.
// ═══════════════════════════════════════════════════════════════════

import 'dart:async';
import 'dart:ui' as ui;

import 'package:audio_service/audio_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:vistream/core/audio/audio_providers.dart';
import 'package:vistream/core/platform/pip_helper.dart';
import 'package:vistream/features/download/application/download_controller.dart';
import 'package:vistream/features/download/domain/download_entry.dart';
import 'package:vistream/features/download/presentation/download_options_sheet.dart';
import 'package:vistream/features/watch/data/stream_repository.dart';
import 'package:vistream/features/watch/domain/watch_video.dart';

/// -1 = disliked, 0 = none, 1 = liked
typedef Reaction = int;

class WatchScreen extends ConsumerStatefulWidget {
  const WatchScreen({
    super.key,
    this.videoId,
    this.localPath,
    this.localTitle,
  }) : assert(
          (videoId != null) ^ (localPath != null),
          'Provide either videoId or localPath, not both',
        );
  final String? videoId;
  final String? localPath;
  final String? localTitle;

  bool get isLocal => localPath != null;

  @override
  ConsumerState<WatchScreen> createState() => _WatchScreenState();
}

class _WatchScreenState extends ConsumerState<WatchScreen>
    with WidgetsBindingObserver {
  final Player _player = Player();
  late final VideoController _controller = VideoController(_player);
  final GlobalKey _videoKey = GlobalKey();

  WatchVideo? _video;
  Object? _error;
  bool _videoOnly = false;
  Reaction _reaction = 0;
  final List<StreamSubscription<dynamic>> _playerSubs = [];

  static const _kReactionPrefix = 'reaction:';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _load();
    if (!widget.isLocal) _loadReaction();
  }

  Future<void> _loadReaction() async {
    final p = await SharedPreferences.getInstance();
    final r = p.getInt('$_kReactionPrefix${widget.videoId}') ?? 0;
    if (mounted) setState(() => _reaction = r);
  }

  Future<void> _setReaction(Reaction r) async {
    if (widget.videoId == null) return;
    setState(() => _reaction = r);
    final p = await SharedPreferences.getInstance();
    if (r == 0) {
      await p.remove('$_kReactionPrefix${widget.videoId}');
    } else {
      await p.setInt('$_kReactionPrefix${widget.videoId}', r);
    }
  }

  void _shareLink() {
    if (widget.videoId == null) {
      // Local playback — share the file via the system share sheet.
      final path = widget.localPath;
      if (path != null) {
        Share.shareXFiles([XFile(path)], subject: _video?.title);
      }
      return;
    }
    final id = widget.videoId!;
    final title = _video?.title ?? 'YouTube video';
    Share.share('https://youtu.be/$id', subject: title);
  }

  void _openDownload() {
    final id = widget.videoId;
    if (id == null) return; // can't redownload a local file
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => DownloadOptionsSheet(
        url: 'https://www.youtube.com/watch?v=$id',
      ),
    );
  }

  Future<void> _load() async {
    try {
      WatchVideo v;
      if (widget.isLocal) {
        // Synthetic WatchVideo for local file. Dimensions start at 16:9
        // and get refreshed once media_kit reports the real width/height.
        final path = widget.localPath!;
        final title = widget.localTitle ??
            path.split(RegExp(r'[\\/]')).last; // basename fallback
        v = WatchVideo(
          id: 'local:$path',
          title: title,
          author: 'Offline',
          thumbnailUrl: '',
          streamUrl: path,
          duration: null,
          videoWidth: 16,
          videoHeight: 9,
        );
      } else {
        final repo = ref.read(streamRepositoryProvider);
        v = await repo.load(widget.videoId!);
      }

      if (!mounted) return;
      await _player.open(Media(v.streamUrl));
      setState(() => _video = v);

      // Subscribe to width/height so PiP aspect stays accurate for both
      // YouTube (initial value matches stream) and local files (we don't
      // know dimensions until libmpv probes the file).
      _playerSubs.add(_player.stream.width.listen((w) => _refreshAspect()));
      _playerSubs.add(_player.stream.height.listen((h) => _refreshAspect()));

      // Bind the MediaSession to this player (best-effort).
      final handler = await ref.read(audioHandlerProvider.future);
      handler?.bind(
        _player,
        MediaItem(
          id: v.id,
          title: v.title,
          artist: v.author,
          artUri: v.thumbnailUrl.isEmpty ? null : Uri.tryParse(v.thumbnailUrl),
          duration: v.duration,
        ),
      );

      // Allow auto-PiP and seed the OS with bounds + aspect.
      await PipHelper.setPiPAllowed(true);
      WidgetsBinding.instance.addPostFrameCallback((_) => _pushBounds());
    } catch (e) {
      if (mounted) setState(() => _error = e);
    }
  }

  void _refreshAspect() {
    final w = _player.state.width;
    final h = _player.state.height;
    final v = _video;
    if (w == null || h == null || w <= 0 || h <= 0 || v == null) return;
    if (v.videoWidth == w && v.videoHeight == h) return;
    setState(() {
      _video = WatchVideo(
        id: v.id,
        title: v.title,
        author: v.author,
        thumbnailUrl: v.thumbnailUrl,
        streamUrl: v.streamUrl,
        duration: v.duration,
        videoWidth: w,
        videoHeight: h,
      );
    });
    WidgetsBinding.instance.addPostFrameCallback((_) => _pushBounds());
  }

  void _pushBounds() {
    final ctx = _videoKey.currentContext;
    final v = _video;
    if (ctx == null || v == null) return;
    final box = ctx.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) return;
    final topLeft = box.localToGlobal(Offset.zero);
    final dpr = ui.PlatformDispatcher.instance.views.first.devicePixelRatio;
    PipHelper.setVideoBounds(
      left: (topLeft.dx * dpr).round(),
      top: (topLeft.dy * dpr).round(),
      right: ((topLeft.dx + box.size.width) * dpr).round(),
      bottom: ((topLeft.dy + box.size.height) * dpr).round(),
      aspectNumerator: v.videoWidth.toDouble(),
      aspectDenominator: v.videoHeight.toDouble(),
    );
  }

  @override
  void didChangeMetrics() {
    // Bounds may move on rotation / split-screen — re-push.
    WidgetsBinding.instance.addPostFrameCallback((_) => _pushBounds());
  }

  @override
  void dispose() {
    for (final s in _playerSubs) {
      s.cancel();
    }
    _playerSubs.clear();
    WidgetsBinding.instance.removeObserver(this);
    PipHelper.setPiPAllowed(false);
    _player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final v = _video;
    final err = _error;

    // Detect PiP mode via window size — when Android shrinks us, hide chrome.
    final size = MediaQuery.of(context).size;
    final inPip = size.shortestSide < 400 && size.aspectRatio != 1;
    final videoOnly = _videoOnly || inPip;

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: videoOnly
          ? null
          : AppBar(
              backgroundColor: Colors.black,
              foregroundColor: Colors.white,
              leading: IconButton(
                icon: const Icon(Icons.keyboard_arrow_down_rounded, size: 28),
                onPressed: () => Navigator.maybePop(context),
              ),
              actions: [
                IconButton(
                  icon: const Icon(Icons.cast_rounded),
                  onPressed: () {},
                ),
                IconButton(
                  icon: const Icon(Icons.more_vert_rounded),
                  onPressed: () {},
                ),
              ],
            ),
      body: SafeArea(
        top: !videoOnly,
        bottom: !videoOnly,
        child: err != null
            ? Center(
                child: Padding(
                  padding: const EdgeInsets.all(32),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.error_outline_rounded,
                          color: Colors.white70, size: 48),
                      const SizedBox(height: 12),
                      Text('$err',
                          textAlign: TextAlign.center,
                          style: const TextStyle(color: Colors.white70)),
                    ],
                  ),
                ),
              )
            : v == null
                ? const Center(child: CircularProgressIndicator())
                : _buildPlayer(v, videoOnly),
      ),
    );
  }

  Widget _buildPlayer(WatchVideo v, bool videoOnly) {
    final videoBox = AspectRatio(
      aspectRatio: v.aspectRatio,
      child: Video(
        key: _videoKey,
        controller: _controller,
        controls: videoOnly ? NoVideoControls : AdaptiveVideoControls,
        fill: Colors.black,
      ),
    );

    if (videoOnly) {
      return Center(child: videoBox);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        videoBox,
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
                  child: Text(
                    v.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      height: 1.3,
                      letterSpacing: -0.2,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 18,
                        backgroundColor: const Color(0xFFE53935),
                        child: Text(
                          v.author.isNotEmpty
                              ? v.author[0].toUpperCase()
                              : '?',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          v.author,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      if (!widget.isLocal)
                        FilledButton(
                          style: FilledButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: Colors.black,
                            shape: const StadiumBorder(),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 18, vertical: 10),
                          ),
                          onPressed: () {},
                          child: const Text('Subscribe',
                              style: TextStyle(fontWeight: FontWeight.w700)),
                        )
                      else
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(99),
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.cloud_off_rounded,
                                  color: Colors.white, size: 14),
                              SizedBox(width: 6),
                              Text('Offline',
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 12)),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 4),
                _ActionRow(
                  isLocal: widget.isLocal,
                  onPip: () async {
                    _pushBounds();
                    await PipHelper.enterPiP();
                  },
                  onVideoOnly: () => setState(() => _videoOnly = !_videoOnly),
                  isVideoOnly: _videoOnly,
                  reaction: _reaction,
                  onLike: () => _setReaction(_reaction == 1 ? 0 : 1),
                  onDislike: () => _setReaction(_reaction == -1 ? 0 : -1),
                  onShare: _shareLink,
                  onSave: _openDownload,
                ),
                const SizedBox(height: 12),
                if (!widget.isLocal) const _ActiveDownloadsBanner(),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _ActionRow extends StatelessWidget {
  const _ActionRow({
    required this.isLocal,
    required this.onPip,
    required this.onVideoOnly,
    required this.isVideoOnly,
    required this.reaction,
    required this.onLike,
    required this.onDislike,
    required this.onShare,
    required this.onSave,
  });
  final bool isLocal;
  final VoidCallback onPip;
  final VoidCallback onVideoOnly;
  final bool isVideoOnly;
  final Reaction reaction;
  final VoidCallback onLike;
  final VoidCallback onDislike;
  final VoidCallback onShare;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    final actions = <_PillSpec>[
      if (!isLocal) ...[
        _PillSpec(
          icon: reaction == 1 ? Icons.thumb_up : Icons.thumb_up_outlined,
          label: 'Like',
          active: reaction == 1,
          onTap: onLike,
        ),
        _PillSpec(
          icon: reaction == -1 ? Icons.thumb_down : Icons.thumb_down_outlined,
          label: 'Dislike',
          active: reaction == -1,
          onTap: onDislike,
        ),
      ],
      _PillSpec(
        icon: Icons.share_outlined,
        label: 'Share',
        onTap: onShare,
      ),
      _PillSpec(
        icon: Icons.picture_in_picture_alt_rounded,
        label: 'PiP',
        onTap: onPip,
      ),
      _PillSpec(
        icon: isVideoOnly
            ? Icons.fullscreen_exit_rounded
            : Icons.fullscreen_rounded,
        label: isVideoOnly ? 'Exit' : 'Theater',
        active: isVideoOnly,
        onTap: onVideoOnly,
      ),
      if (!isLocal)
        _PillSpec(
          icon: Icons.download_outlined,
          label: 'Save',
          onTap: onSave,
        ),
    ];
    return SizedBox(
      height: 76,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: actions.length,
        separatorBuilder: (_, i) => const SizedBox(width: 8),
        itemBuilder: (_, i) => _PillAction(spec: actions[i]),
      ),
    );
  }
}

class _PillSpec {
  const _PillSpec({
    required this.icon,
    required this.label,
    required this.onTap,
    this.active = false,
  });
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool active;
}

class _PillAction extends StatelessWidget {
  const _PillAction({required this.spec});
  final _PillSpec spec;

  @override
  Widget build(BuildContext context) {
    final bg = spec.active
        ? Colors.white
        : Colors.white.withValues(alpha: 0.08);
    final fg = spec.active ? Colors.black : Colors.white;
    return Material(
      color: bg,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: spec.onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(spec.icon, color: fg, size: 18),
              const SizedBox(width: 8),
              Text(
                spec.label,
                style: TextStyle(
                  color: fg,
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Inline banner that shows currently downloading items + a "see all" link
/// to the Downloads screen. Lives at the bottom of the watch info column.
class _ActiveDownloadsBanner extends ConsumerWidget {
  const _ActiveDownloadsBanner();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final entries = ref.watch(downloadControllerProvider);
    final active = entries.where((e) => e.isActive).toList();
    if (active.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Material(
        color: Colors.white.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: () => context.push('/downloads'),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 12, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.downloading_rounded,
                        color: Colors.white, size: 18),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        active.length == 1
                            ? 'Downloading ${active.first.filename}'
                            : 'Downloading ${active.length} files',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                        ),
                      ),
                    ),
                    const Icon(Icons.chevron_right_rounded,
                        color: Colors.white70, size: 20),
                  ],
                ),
                const SizedBox(height: 10),
                for (final e in active.take(2)) ...[
                  _BannerProgressRow(entry: e),
                  if (e != active.take(2).last) const SizedBox(height: 8),
                ],
                if (active.length > 2) ...[
                  const SizedBox(height: 6),
                  Text(
                    '+${active.length - 2} more',
                    style: const TextStyle(
                      color: Colors.white60,
                      fontSize: 11,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _BannerProgressRow extends StatelessWidget {
  const _BannerProgressRow({required this.entry});
  final DownloadEntry entry;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                entry.filename,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 12,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Text(
              '${(entry.progress * 100).toStringAsFixed(0)}%',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 11,
                fontWeight: FontWeight.w700,
                fontFeatures: [FontFeature.tabularFigures()],
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        ClipRRect(
          borderRadius: BorderRadius.circular(99),
          child: LinearProgressIndicator(
            value: entry.progress > 0 ? entry.progress : null,
            minHeight: 4,
            backgroundColor: Colors.white.withValues(alpha: 0.15),
            valueColor:
                const AlwaysStoppedAnimation(Color(0xFFE53935)),
          ),
        ),
      ],
    );
  }
}

