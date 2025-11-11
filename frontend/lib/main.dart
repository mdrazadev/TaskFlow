import 'package:flutter/material.dart';
import 'package:frontend/res/routes/app_routes.dart';
import 'package:frontend/res/routes/routes_name.dart';
import 'package:frontend/screens/home/home_provider.dart';
import 'package:frontend/screens/login/login_provider.dart';
import 'package:frontend/screens/splash/splash_provider.dart';
import 'package:google_fonts/google_fonts.dart' show GoogleFonts;
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) {
            final splashProvider = SplashProvider();
            // splashProvider.isLoggedIn();
            return splashProvider;
          },
        ),
        ChangeNotifierProvider(create: (_) => LoginProvider()),
        ChangeNotifierProvider(create: (_) => HomeProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Task Flow',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        textTheme: GoogleFonts.robotoTextTheme(),
      ),
      initialRoute: RoutesName.splash,
      routes: AppRoutes.routes,
    );
  }
}
