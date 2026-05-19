import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/settings_providers.dart';

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final prefsAsync = ref.watch(userPreferencesProvider);
    return prefsAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('Erro: $e')),
      data: (prefs) => ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Configurações',
              style: Theme.of(context).textTheme.displayMedium),
          const SizedBox(height: 24),
          SwitchListTile(
            title: const Text('Exibir saldo'),
            value: prefs.showBalance,
            onChanged: (v) => ref
                .read(settingsNotifierProvider.notifier)
                .save(prefs.copyWith(showBalance: v)),
          ),
          SwitchListTile(
            title: const Text('Exibir centavos'),
            value: prefs.showCents,
            onChanged: (v) => ref
                .read(settingsNotifierProvider.notifier)
                .save(prefs.copyWith(showCents: v)),
          ),
        ],
      ),
    );
  }
}
