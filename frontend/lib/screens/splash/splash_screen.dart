import 'package:flutter/material.dart';
import 'package:frontend/screens/splash/splash_provider.dart';
import 'package:provider/provider.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<SplashProvider>(context);
    provider.isLoggedIn(context);
    return Scaffold(
      body: Center(
        child: Column(
          spacing: 10,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.task_alt_outlined, size: 80),
            Text("TaskFlow", style: Theme.of(context).textTheme.headlineLarge),
            Text(
              "Organize your life, one task at a time.",
              style: Theme.of(context).textTheme.labelMedium,
            ),
          ],
        ),
      ),
    );
  }
}
