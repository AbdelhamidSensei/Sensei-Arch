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

import 'dart:ui' as ui;

import 'package:audio_service/audio_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';

import 'package:vistream/core/audio/audio_providers.dart';
import 'package:vistream/core/platform/pip_helper.dart';
import 'package:vistream/features/watch/data/stream_repository.dart';
import 'package:vistream/features/watch/domain/watch_video.dart';

class WatchScreen extends ConsumerStatefulWidget {
  const WatchScreen({super.key, required this.videoId});
  final String videoId;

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

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _load();
  }

  Future<void> _load() async {
    try {
      final repo = ref.read(streamRepositoryProvider);
      final v = await repo.load(widget.videoId);
      if (!mounted) return;
      await _player.open(Media(v.streamUrl));
      setState(() => _video = v);

      // Bind the MediaSession to this player (best-effort; if the
      // foreground service fails to init we still play, just no notif).
      final handler = await ref.read(audioHandlerProvider.future);
      handler?.bind(
        _player,
        MediaItem(
          id: v.id,
          title: v.title,
          artist: v.author,
          artUri: Uri.tryParse(v.thumbnailUrl),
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
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 4),
                _ActionRow(
                  onPip: () async {
                    _pushBounds();
                    await PipHelper.enterPiP();
                  },
                  onVideoOnly: () => setState(() => _videoOnly = !_videoOnly),
                  isVideoOnly: _videoOnly,
                ),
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
    required this.onPip,
    required this.onVideoOnly,
    required this.isVideoOnly,
  });
  final VoidCallback onPip;
  final VoidCallback onVideoOnly;
  final bool isVideoOnly;

  @override
  Widget build(BuildContext context) {
    final actions = [
      (Icons.thumb_up_outlined, 'Like', null),
      (Icons.thumb_down_outlined, 'Dislike', null),
      (Icons.share_outlined, 'Share', null),
      (Icons.picture_in_picture_alt_rounded, 'PiP', onPip),
      (
        isVideoOnly ? Icons.fullscreen_exit_rounded : Icons.fullscreen_rounded,
        isVideoOnly ? 'Exit' : 'Theater',
        onVideoOnly,
      ),
      (Icons.download_outlined, 'Save', null),
    ];
    return SizedBox(
      height: 76,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: actions.length,
        separatorBuilder: (_, i) => const SizedBox(width: 8),
        itemBuilder: (_, i) {
          final (icon, label, onTap) = actions[i];
          return _PillAction(icon: icon, label: label, onTap: onTap);
        },
      ),
    );
  }
}

class _PillAction extends StatelessWidget {
  const _PillAction({required this.icon, required this.label, this.onTap});
  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white.withValues(alpha: 0.08),
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: Colors.white, size: 18),
              const SizedBox(width: 8),
              Text(label,
                  style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 13)),
            ],
          ),
        ),
      ),
    );
  }
}

