import 'package:material_ui/material_ui.dart';
import 'package:trekmitra/pages/splash_page.dart';
import 'package:trekmitra/theme/app_theme.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "TrekMitra",
      debugShowCheckedModeBanner: false,
      theme: getApplicationTheme(),
      home: const SplashPage(),
    ); // MaterialApp
  }
}
