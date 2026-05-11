import 'package:fitness_splash/core/theme/logics/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, // 1. Ye add karo
          children: [
            Text(
              'Hello',
              style: TextStyle(
                color: Theme.of(context).colorScheme.primary,
                fontSize: 40,
              ),
            ),
            const SizedBox(height: 20), // 2. Spacing ke liye
            IconButton(
              iconSize: 40, // 3. Size barha do
              color: Theme.of(
                context,
              ).colorScheme.primary, // 4. Color explicit do
              icon: Icon(
                context.watch<ThemeProvider>().isDark
                    ? Icons.wb_sunny_outlined
                    : Icons.nightlight_round,
              ),
              onPressed: () {
                context.read<ThemeProvider>().toggleTheme();
              },
            ),
          ],
        ),
      ),
    );
  }
}
