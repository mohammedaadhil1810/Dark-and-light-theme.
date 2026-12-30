import 'package:flutter/material.dart';
import 'data/theme_store.dart';
import 'screens/home_screen.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await ThemeStore.load(); // read the saved choice before the first frame
  runApp(const Lesson20App());
}

class Lesson20App extends StatelessWidget {
  const Lesson20App({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: ThemeStore.mode,
      builder: (context, mode, _) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light(),
        darkTheme: AppTheme.dark(),
        themeMode: mode,
        home: const HomeScreen(),
      ),
    );
  }
}
