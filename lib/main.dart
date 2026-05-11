import 'package:fitness_splash/core/theme/app_theme.dart';
import 'package:fitness_splash/core/theme/logics/theme_provider.dart';
import 'package:fitness_splash/src/features/auth/view/login_screen.dart';
import 'package:fitness_splash/src/features/firstscreen/view/my_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => ThemeProvider())],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        final themeProvider = context.watch<ThemeProvider>();
        return MaterialApp(
          theme: AppTheme.lightheme,
          darkTheme: AppTheme.darktheme,
          themeMode: themeProvider.isDark ? ThemeMode.dark : ThemeMode.light,
          debugShowCheckedModeBanner: false,
          home: child,
        );
      },
      child: MyWidget(),
    );
  }
}
