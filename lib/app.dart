import 'package:material_ui/material_ui.dart';
import 'package:smart_bike_car_rental/pages/splash_screen_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Smart Bike and Car Rental',

      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'OpenSans',
        scaffoldBackgroundColor: const Color(0xFFF7F8FC),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF537FC7)),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF7F8FC),
          foregroundColor: Color(0xFF17243A),
          elevation: 0,
          centerTitle: false,
        ),
      ),

      home: const SplashScreenPage(),
    );
  }
}
