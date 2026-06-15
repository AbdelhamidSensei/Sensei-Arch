import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';

import 'package:vistream/features/download/application/download_controller.dart';
import 'package:vistream/features/download/domain/download_entry.dart';

class DownloadsScreen extends ConsumerWidget {
  const DownloadsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final entries = ref.watch(downloadControllerProvider);
    final theme = Theme.of(context);

    final active = entries.where((e) => e.isActive).toList()
      ..sort((a, b) => b.createdAtMs.compareTo(a.createdAtMs));
    final done = entries.where((e) => !e.isActive).toList()
      ..sort((a, b) => b.createdAtMs.compareTo(a.createdAtMs));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Downloads'),
        actions: [
          if (done.isNotEmpty)
            IconButton(
              tooltip: 'Clear finished',
              icon: const Icon(Icons.delete_sweep_rounded),
              onPressed: () =>
                  ref.read(downloadControllerProvider.notifier).clearCompleted(),
            ),
        ],
      ),
      body: entries.isEmpty
          ? _Empty()
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
              children: [
                if (active.isNotEmpty) ...[
                  _SectionLabel(label: 'In progress (${active.length})'),
                  const SizedBox(height: 8),
                  for (final e in active) _DownloadRow(entry: e),
                  const SizedBox(height: 20),
                ],
                if (done.isNotEmpty) ...[
                  _SectionLabel(label: 'History (${done.length})'),
                  const SizedBox(height: 8),
                  for (final e in done) _DownloadRow(entry: e),
                ],
              ],
            ),
      backgroundColor: theme.scaffoldBackgroundColor,
    );
  }
}

class _Empty extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.cloud_download_outlined,
              size: 72,
              color:
                  theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.5)),
          const SizedBox(height: 12),
          Text('No downloads yet', style: theme.textTheme.titleMedium),
          const SizedBox(height: 4),
          Text('Saved videos and audio will show up here',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              )),
        ],
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel({required this.label});
  final String label;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 8, 4, 4),
      child: Text(
        label.toUpperCase(),
        style: theme.textTheme.labelSmall?.copyWith(
          color: theme.colorScheme.primary,
          fontWeight: FontWeight.w800,
          letterSpacing: 1.3,
        ),
      ),
    );
  }
}

class _DownloadRow extends ConsumerWidget {
  const _DownloadRow({required this.entry});
  final DownloadEntry entry;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final controller = ref.read(downloadControllerProvider.notifier);

    final isPlayable = entry.status == DownloadStatus.completed &&
        entry.filePath != null &&
        File(entry.filePath!).existsSync();

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(16),
        border:
            Border.all(color: scheme.outlineVariant.withValues(alpha: 0.3)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isPlayable
              ? () => context.push(
                    '/play',
                    extra: {
                      'path': entry.filePath,
                      'title': entry.filename,
                    },
                  )
              : null,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: _statusColor(entry, scheme)
                            .withValues(alpha: 0.18),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(
                        isPlayable
                            ? Icons.play_arrow_rounded
                            : _statusIcon(entry),
                        color: _statusColor(entry, scheme),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            entry.filename,
                            style: theme.textTheme.titleSmall
                                ?.copyWith(fontWeight: FontWeight.w700),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            isPlayable ? 'Tap to play offline' : _subtitleFor(entry),
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                    _RowMenu(entry: entry, controller: controller),
                  ],
                ),
                if (entry.isActive) ...[
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(99),
                    child: LinearProgressIndicator(
                      value: entry.progress > 0 ? entry.progress : null,
                      minHeight: 6,
                      backgroundColor:
                          scheme.surfaceContainerHigh.withValues(alpha: 0.6),
                      valueColor: AlwaysStoppedAnimation(scheme.primary),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '${(entry.progress * 100).toStringAsFixed(0)}%',
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                      fontFeatures: const [FontFeature.tabularFigures()],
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

  String _subtitleFor(DownloadEntry e) {
    switch (e.status) {
      case DownloadStatus.enqueued:
        return 'Waiting…';
      case DownloadStatus.running:
        return 'Downloading…';
      case DownloadStatus.paused:
        return 'Paused';
      case DownloadStatus.completed:
        return 'Saved';
      case DownloadStatus.canceled:
        return 'Canceled';
      case DownloadStatus.failed:
        return e.errorMessage ?? 'Failed';
    }
  }

  Color _statusColor(DownloadEntry e, ColorScheme s) {
    switch (e.status) {
      case DownloadStatus.completed:
        return Colors.green;
      case DownloadStatus.failed:
      case DownloadStatus.canceled:
        return Colors.redAccent;
      default:
        return s.primary;
    }
  }

  IconData _statusIcon(DownloadEntry e) {
    switch (e.status) {
      case DownloadStatus.completed:
        return Icons.check_rounded;
      case DownloadStatus.failed:
        return Icons.error_outline_rounded;
      case DownloadStatus.canceled:
        return Icons.block_rounded;
      case DownloadStatus.paused:
        return Icons.pause_rounded;
      default:
        return Icons.downloading_rounded;
    }
  }
}

class _RowMenu extends StatelessWidget {
  const _RowMenu({required this.entry, required this.controller});
  final DownloadEntry entry;
  final DownloadController controller;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      icon: const Icon(Icons.more_vert_rounded),
      onSelected: (v) async {
        switch (v) {
          case 'pause':
            await controller.pause(entry.taskId);
            break;
          case 'resume':
            await controller.resume(entry.taskId);
            break;
          case 'cancel':
            await controller.cancel(entry.taskId);
            break;
          case 'remove':
            await controller.remove(entry.taskId);
            break;
          case 'retry':
            await controller.retry(entry.taskId);
            break;
          case 'share':
            final p = entry.filePath;
            if (p != null && File(p).existsSync()) {
              await Share.shareXFiles([XFile(p)], subject: entry.filename);
            }
            break;
          case 'play':
            final p = entry.filePath;
            if (p != null && File(p).existsSync()) {
              if (context.mounted) {
                context.push('/play', extra: {
                  'path': p,
                  'title': entry.filename,
                });
              }
            }
            break;
        }
      },
      itemBuilder: (_) => [
        if (entry.status == DownloadStatus.completed &&
            entry.filePath != null)
          const PopupMenuItem(value: 'play', child: Text('Play')),
        if (entry.status == DownloadStatus.running)
          const PopupMenuItem(value: 'pause', child: Text('Pause')),
        if (entry.status == DownloadStatus.paused)
          const PopupMenuItem(value: 'resume', child: Text('Resume')),
        if (entry.isActive)
          const PopupMenuItem(value: 'cancel', child: Text('Cancel')),
        if (entry.status == DownloadStatus.failed ||
            entry.status == DownloadStatus.canceled ||
            (entry.status == DownloadStatus.running && entry.progress == 0))
          const PopupMenuItem(value: 'retry', child: Text('Retry')),
        if (entry.status == DownloadStatus.completed)
          const PopupMenuItem(value: 'share', child: Text('Share file')),
        const PopupMenuItem(value: 'remove', child: Text('Remove from list')),
      ],
    );
  }
}
