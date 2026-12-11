import 'package:material_ui/material_ui.dart';
import 'package:trekmitra/app_colors.dart';
import 'package:trekmitra/pages/splash_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "TrekMitra",
      debugShowCheckedModeBanner: false,
      // Sabai page ko background ra color ek thau bata
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
      ),
      home: const SplashPage(),
    ); // MaterialApp
  }
}
