import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../download/presentation/download_options_sheet.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: _HeroHeader()),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              sliver: SliverList.list(
                children: [
                  Text(
                    'Discover',
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.4,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _PlatformTile(
                    icon: Icons.play_circle_rounded,
                    name: 'YouTube',
                    subtitle: 'Trending feed · Shorts · music',
                    gradient: const [Color(0xFFFF1744), Color(0xFFD500F9)],
                    onTap: () => context.push('/feed'),
                  ),
                  const SizedBox(height: 12),
                  _PlatformTile(
                    icon: Icons.download_rounded,
                    name: 'Download',
                    subtitle: 'Save any video for offline',
                    gradient: const [Color(0xFF2962FF), Color(0xFF00B0FF)],
                    onTap: () => _showDownloadDialog(context),
                  ),
                  const SizedBox(height: 12),
                  _PlatformTile(
                    icon: Icons.link_rounded,
                    name: 'Paste link',
                    subtitle: 'Open any YouTube URL or ID',
                    gradient: const [Color(0xFF00C853), Color(0xFFAEEA00)],
                    onTap: () => _showUrlDialog(context),
                  ),
                  const SizedBox(height: 28),
                  Text(
                    'Privacy',
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.4,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const _PrivacyChips(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showUrlDialog(BuildContext context) {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: const Text('Open video'),
        content: TextField(
          controller: controller,
          autofocus: true,
          keyboardType: TextInputType.url,
          decoration: const InputDecoration(
            hintText: 'youtu.be/… or video ID',
            prefixIcon: Icon(Icons.link_rounded),
          ),
          onSubmitted: (value) {
            Navigator.pop(ctx);
            _navigateToUrl(context, value);
          },
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(ctx);
              _navigateToUrl(context, controller.text);
            },
            child: const Text('Play'),
          ),
        ],
      ),
    );
  }

  void _showDownloadDialog(BuildContext context) {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: const Text('Download video'),
        content: TextField(
          controller: controller,
          autofocus: true,
          keyboardType: TextInputType.url,
          decoration: const InputDecoration(
            hintText: 'youtu.be/… or video ID',
            prefixIcon: Icon(Icons.download_rounded),
          ),
          onSubmitted: (value) {
            Navigator.pop(ctx);
            _openDownloadOptions(context, value);
          },
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(ctx);
              _openDownloadOptions(context, controller.text);
            },
            child: const Text('Next'),
          ),
        ],
      ),
    );
  }

  void _openDownloadOptions(BuildContext context, String url) {
    final input = url.trim();
    if (input.isEmpty) return;
    
    final id = _extractVideoId(input);
    if (id != null) {
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (context) => DownloadOptionsSheet(url: 'https://www.youtube.com/watch?v=$id'),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter a valid YouTube video URL or ID')),
      );
    }
  }

  void _navigateToUrl(BuildContext context, String url) {
    final input = url.trim();
    if (input.isEmpty) return;
    final id = _extractVideoId(input);
    if (id != null) {
      context.push('/watch/$id');
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter a YouTube video URL or ID')),
      );
    }
  }

  String? _extractVideoId(String input) {
    final raw = input.startsWith('http') ? input : 'https://$input';
    final uri = Uri.tryParse(raw);
    if (uri == null) {
      return RegExp(r'^[A-Za-z0-9_-]{11}$').hasMatch(input) ? input : null;
    }
    if (uri.host.contains('youtu.be')) {
      return uri.pathSegments.isNotEmpty ? uri.pathSegments.first : null;
    }
    final v = uri.queryParameters['v'];
    if (v != null && v.isNotEmpty) return v;
    final shortsIdx = uri.pathSegments.indexOf('shorts');
    if (shortsIdx != -1 && shortsIdx + 1 < uri.pathSegments.length) {
      return uri.pathSegments[shortsIdx + 1];
    }
    return null;
  }
}

class _HeroHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            scheme.primary.withValues(alpha: 0.25),
            scheme.primary.withValues(alpha: 0.05),
            Colors.transparent,
          ],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFFF1744), Color(0xFFD500F9)],
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.play_arrow_rounded,
                    color: Colors.white, size: 24),
              ),
              const SizedBox(width: 12),
              Text(
                'Vistream',
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.5,
                ),
              ),
              const Spacer(),
              IconButton(
                icon: const Icon(Icons.download_rounded),
                tooltip: 'Downloads',
                onPressed: () => GoRouter.of(context).push('/downloads'),
              ),
              IconButton(
                icon: const Icon(Icons.settings_rounded),
                tooltip: 'Settings',
                onPressed: () => GoRouter.of(context).push('/settings'),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Text(
            'Watch without\nthe noise.',
            style: theme.textTheme.displaySmall?.copyWith(
              fontWeight: FontWeight.w800,
              letterSpacing: -1.2,
              height: 1.1,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Ad-free YouTube — background play, picture-in-picture, no tracking.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _PlatformTile extends StatelessWidget {
  const _PlatformTile({
    required this.icon,
    required this.name,
    required this.subtitle,
    required this.gradient,
    required this.onTap,
  });

  final IconData icon;
  final String name;
  final String subtitle;
  final List<Color> gradient;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(20),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Ink(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: scheme.surfaceContainerHighest.withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: scheme.outlineVariant.withValues(alpha: 0.3),
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: gradient),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: gradient.first.withValues(alpha: 0.35),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Icon(icon, color: Colors.white, size: 30),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_rounded,
                color: scheme.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PrivacyChips extends StatelessWidget {
  const _PrivacyChips();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final items = [
      (Icons.block_rounded, 'No ads'),
      (Icons.visibility_off_rounded, 'No tracking'),
      (Icons.picture_in_picture_alt_rounded, 'Picture-in-picture'),
      (Icons.headphones_rounded, 'Background audio'),
    ];
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final (icon, label) in items)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: scheme.surfaceContainerHighest.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: scheme.outlineVariant.withValues(alpha: 0.3),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 16, color: scheme.primary),
                const SizedBox(width: 6),
                Text(label,
                    style: theme.textTheme.labelMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    )),
              ],
            ),
          ),
      ],
    );
  }
}
