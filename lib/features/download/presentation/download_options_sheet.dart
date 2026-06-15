import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:youtube_explode_dart/youtube_explode_dart.dart';
import '../application/download_service.dart';

class DownloadOptionsSheet extends ConsumerStatefulWidget {
  const DownloadOptionsSheet({super.key, required this.url});
  final String url;

  @override
  ConsumerState<DownloadOptionsSheet> createState() =>
      _DownloadOptionsSheetState();
}

class _DownloadOptionsSheetState extends ConsumerState<DownloadOptionsSheet> {
  final _yt = YoutubeExplode();
  Video? _video;
  StreamManifest? _manifest;
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _fetchInfo();
  }

  @override
  void dispose() {
    _yt.close();
    super.dispose();
  }

  Future<void> _fetchInfo() async {
    try {
      final videoId = VideoId(widget.url);
      _video = await _yt.videos.get(videoId);
      _manifest = await _yt.videos.streamsClient.getManifest(videoId);
    } catch (e) {
      _error = e.toString();
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  String _formatSize(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
    if (bytes < 1024 * 1024 * 1024) {
      return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
    }
    return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(2)} GB';
  }

  String _sanitizeFilename(String name) =>
      name.replaceAll(RegExp(r'[\\/:*?"<>|]'), '_');

  Future<void> _startDownload(StreamInfo stream, String extension,
      {String suffix = ''}) async {
    if (_video == null) return;
    final service = ref.read(downloadServiceProvider);
    final base = _sanitizeFilename(_video!.title);
    final filename = suffix.isEmpty
        ? '$base.$extension'
        : '$base ($suffix).$extension';

    final result = await service.startDownload(
      url: stream.url.toString(),
      filename: filename,
    );

    if (!mounted) return;
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          result.success
              ? 'Download started in background'
              : 'Download failed: ${result.error ?? 'unknown error'}',
        ),
        duration: const Duration(seconds: 4),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    if (_isLoading) {
      return const SizedBox(
        height: 200,
        child: Center(child: CircularProgressIndicator()),
      );
    }
    if (_error != null || _manifest == null || _video == null) {
      return Container(
        height: 200,
        padding: const EdgeInsets.all(16),
        child: Center(
          child: Text('Failed to load video info.\n$_error',
              textAlign: TextAlign.center),
        ),
      );
    }

    final muxed = _manifest!.muxed.sortByVideoQuality();
    final videoOnly = _manifest!.videoOnly.sortByVideoQuality();
    final audio = _manifest!.audioOnly.sortByBitrate().toList().reversed;

    return DraggableScrollableSheet(
      initialChildSize: 0.7,
      maxChildSize: 0.95,
      minChildSize: 0.4,
      expand: false,
      builder: (context, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius:
                const BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            children: [
              // grab handle
              Container(
                margin: const EdgeInsets.only(top: 10),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: theme.colorScheme.onSurfaceVariant
                      .withValues(alpha: 0.4),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    if (_video!.thumbnails.mediumResUrl.isNotEmpty)
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.network(
                          _video!.thumbnails.mediumResUrl,
                          width: 96,
                          height: 54,
                          fit: BoxFit.cover,
                        ),
                      ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _video!.title,
                            style: theme.textTheme.titleMedium
                                ?.copyWith(fontWeight: FontWeight.w700),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            _video!.author,
                            style: theme.textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const Divider(height: 1),
              Expanded(
                child: ListView(
                  controller: scrollController,
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
                  children: [
                    if (muxed.isNotEmpty) ...[
                      _SectionHeader(
                        title: 'Video + Audio',
                        subtitle: 'Plays anywhere · ready to go',
                      ),
                      const SizedBox(height: 8),
                      for (final s in muxed)
                        _StreamTile(
                          title: '${s.videoResolution.height}p',
                          subtitle:
                              '${_formatSize(s.size.totalBytes)} · ${s.container.name.toUpperCase()}',
                          icon: Icons.movie_outlined,
                          onTap: () =>
                              _startDownload(s, s.container.name),
                        ),
                      const SizedBox(height: 20),
                    ],
                    if (videoOnly.isNotEmpty) ...[
                      _SectionHeader(
                        title: 'High-res (video only)',
                        subtitle:
                            'Higher quality · no audio · merge later with ffmpeg',
                      ),
                      const SizedBox(height: 8),
                      for (final s in videoOnly)
                        _StreamTile(
                          title: '${s.videoResolution.height}p',
                          subtitle:
                              '${_formatSize(s.size.totalBytes)} · ${s.container.name.toUpperCase()} · video only',
                          icon: Icons.high_quality_rounded,
                          onTap: () => _startDownload(
                            s,
                            s.container.name,
                            suffix: 'video',
                          ),
                        ),
                      const SizedBox(height: 20),
                    ],
                    if (audio.isNotEmpty) ...[
                      _SectionHeader(
                        title: 'Audio only',
                        subtitle: 'Music · podcasts · pair with video-only',
                      ),
                      const SizedBox(height: 8),
                      for (final s in audio)
                        _StreamTile(
                          title:
                              '${s.bitrate.kiloBitsPerSecond.round()} kbps',
                          subtitle:
                              '${_formatSize(s.size.totalBytes)} · ${s.container.name.toUpperCase()}',
                          icon: Icons.audiotrack_rounded,
                          onTap: () => _startDownload(
                            s,
                            s.container.name,
                            suffix: 'audio',
                          ),
                        ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, required this.subtitle});
  final String title;
  final String subtitle;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title.toUpperCase(),
          style: theme.textTheme.labelSmall?.copyWith(
            color: theme.colorScheme.primary,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          subtitle,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

class _StreamTile extends StatelessWidget {
  const _StreamTile({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
  });
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.4),
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: onTap,
          child: Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color:
                        theme.colorScheme.primary.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, color: theme.colorScheme.primary),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: theme.textTheme.titleSmall
                            ?.copyWith(fontWeight: FontWeight.w700),
                      ),
                      Text(
                        subtitle,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.download_rounded,
                    color: theme.colorScheme.onSurfaceVariant),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
