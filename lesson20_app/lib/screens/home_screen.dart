import 'package:flutter/material.dart';
import '../data/theme_store.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Theme demo')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ValueListenableBuilder<ThemeMode>(
            valueListenable: ThemeStore.mode,
            builder: (context, mode, _) => SegmentedButton<ThemeMode>(
              segments: const [
                ButtonSegment(value: ThemeMode.system, label: Text('System')),
                ButtonSegment(value: ThemeMode.light, label: Text('Light')),
                ButtonSegment(value: ThemeMode.dark, label: Text('Dark')),
              ],
              selected: {mode},
              onSelectionChanged: (s) => ThemeStore.set(s.first),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('வணக்கம்! Sample title that is long enough to wrap onto a second line on a small phone',
                      style: theme.textTheme.titleMedium),
                  const SizedBox(height: 8),
                  Text('Secondary text uses the muted colour from AppColors.',
                      style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant)),
                  const SizedBox(height: 12),
                  FilledButton(onPressed: () {}, child: const Text('Primary button')),
                  const SizedBox(height: 8),
                  OutlinedButton(onPressed: () {}, child: const Text('Outlined button')),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
