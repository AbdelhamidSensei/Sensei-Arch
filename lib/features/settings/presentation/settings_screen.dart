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
      appBar: AppBar(title: const Text('Settings'), centerTitle: true),
      body: ListView(
        children: [
          ListTile(
            title: const Text('Default quality'),
            subtitle: Text('${s.preferredHeight}p'),
            trailing: DropdownButton<int>(
              value: s.preferredHeight,
              items: const [
                DropdownMenuItem(value: 360, child: Text('360p')),
                DropdownMenuItem(value: 480, child: Text('480p')),
                DropdownMenuItem(value: 720, child: Text('720p')),
                DropdownMenuItem(value: 1080, child: Text('1080p')),
              ],
              onChanged: (v) =>
                  v == null ? null : update(s.copyWith(preferredHeight: v)),
            ),
          ),
          SwitchListTile(
            title: const Text('SponsorBlock'),
            subtitle: const Text('Auto-skip sponsor segments'),
            value: s.sponsorBlock,
            onChanged: (v) => update(s.copyWith(sponsorBlock: v)),
          ),
          SwitchListTile(
            title: const Text('Background audio'),
            subtitle: const Text('Keep playing when minimized'),
            value: s.backgroundAudio,
            onChanged: (v) => update(s.copyWith(backgroundAudio: v)),
          ),
          const Divider(),
          const ListTile(
            title: Text('Vistream'),
            subtitle: Text('v2.0.0 — native extraction · no ads · no tracking'),
          ),
        ],
      ),
    );
  }
}
