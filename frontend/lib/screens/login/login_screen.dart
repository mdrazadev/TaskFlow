import 'package:flutter/material.dart';
import 'package:frontend/res/routes/routes_name.dart' show RoutesName;
import 'package:frontend/screens/login/login_provider.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<LoginProvider>(context);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.task_alt_outlined, size: 30),
                  SizedBox(width: 5),
                  Text(
                    "TaskFlow",
                    style: Theme.of(context).textTheme.headlineLarge,
                  ),
                ],
              ),
              SizedBox(height: 10),
              Text(
                "Welcome Back!",
                style: Theme.of(
                  context,
                ).textTheme.titleLarge!.copyWith(fontSize: 25),
              ),
              Text("Log in to continue to your account."),
              SizedBox(height: 20),
              Flexible(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextFormField(
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        contentPadding: EdgeInsets.all(8),
                        labelText: "Email",
                      ),
                    ),
                    SizedBox(height: 20),
                    TextFormField(
                      obscureText: provider.isPasswordHidden,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        contentPadding: EdgeInsets.all(8),
                        labelText: "Password",
                        suffixIcon: IconButton(
                          onPressed: provider.togglePassVisibility,
                          icon: Icon(
                            provider.isPasswordHidden
                                ? Icons.visibility
                                : Icons.visibility_off,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamedAndRemoveUntil(
                      // ignore: use_build_context_synchronously
                      context,
                      RoutesName.home,
                      (route) => false,
                    );
                  },
                  child: const Text("Login"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
