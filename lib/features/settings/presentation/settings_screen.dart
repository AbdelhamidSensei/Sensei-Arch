import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:vistream/features/settings/data/settings_service.dart';
import 'package:vistream/features/settings/domain/app_settings.dart';
import 'package:vistream/features/settings/presentation/settings_providers.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(appSettingsProvider);
    final notifier = ref.read(appSettingsProvider.notifier);
    void update(AppSettings s2) {
      notifier.state = s2;
      SettingsService.save(s2);
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          _SectionHeader(title: 'Playback'),
          _SettingsCard(children: [
            _QualityTile(
              value: s.preferredHeight,
              onChanged: (v) => update(s.copyWith(preferredHeight: v)),
            ),
            const _DividerLine(),
            SwitchListTile(
              secondary: const Icon(Icons.headphones_rounded),
              title: const Text('Background audio'),
              subtitle: const Text('Keep playing when minimized'),
              value: s.backgroundAudio,
              onChanged: (v) => update(s.copyWith(backgroundAudio: v)),
            ),
          ]),
          const SizedBox(height: 20),
          _SectionHeader(title: 'Privacy'),
          _SettingsCard(children: [
            SwitchListTile(
              secondary: const Icon(Icons.fast_forward_rounded),
              title: const Text('SponsorBlock'),
              subtitle: const Text('Auto-skip sponsor segments'),
              value: s.sponsorBlock,
              onChanged: (v) => update(s.copyWith(sponsorBlock: v)),
            ),
          ]),
          const SizedBox(height: 20),
          _SectionHeader(title: 'About'),
          _SettingsCard(children: [
            ListTile(
              leading: Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFFF1744), Color(0xFFD500F9)],
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.play_arrow_rounded,
                    color: Colors.white, size: 22),
              ),
              title: const Text('Vistream'),
              subtitle: const Text(
                  'v2.0.0 · native extraction · no ads · no tracking'),
            ),
          ]),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title});
  final String title;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 12, 8, 8),
      child: Text(
        title.toUpperCase(),
        style: theme.textTheme.labelSmall?.copyWith(
          color: theme.colorScheme.primary,
          fontWeight: FontWeight.w800,
          letterSpacing: 1.4,
        ),
      ),
    );
  }
}

class _SettingsCard extends StatelessWidget {
  const _SettingsCard({required this.children});
  final List<Widget> children;
  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: scheme.outlineVariant.withValues(alpha: 0.3),
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(children: children),
    );
  }
}

class _DividerLine extends StatelessWidget {
  const _DividerLine();
  @override
  Widget build(BuildContext context) => Divider(
        height: 0.6,
        color: Theme.of(context)
            .colorScheme
            .outlineVariant
            .withValues(alpha: 0.3),
      );
}

class _QualityTile extends StatelessWidget {
  const _QualityTile({required this.value, required this.onChanged});
  final int value;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    const options = [360, 480, 720, 1080];
    return ListTile(
      leading: const Icon(Icons.high_quality_rounded),
      title: const Text('Default quality'),
      subtitle: Padding(
        padding: const EdgeInsets.only(top: 8),
        child: Wrap(
          spacing: 8,
          children: [
            for (final o in options)
              ChoiceChip(
                label: Text('${o}p'),
                selected: value == o,
                onSelected: (_) => onChanged(o),
              ),
          ],
        ),
      ),
    );
  }
}
