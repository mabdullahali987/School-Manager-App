import 'package:flutter/material.dart';
import 'package:login_funnctionalit/home_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:login_funnctionalit/signup_screen.dart';
import 'auth/auth_provider.dart';

class LoginScreen extends ConsumerWidget {
  LoginScreen({super.key});

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);
    final authNotifier = ref.read(authProvider.notifier);

    ref.listen(authProvider, (prev, next) {
      print("LISTENER -> ${next.isLoggedIn}");

      if (next.isLoggedIn == true) {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => HomeScreen()),
        );
      }
    });

    return Scaffold(
      body: Container(
        color: Colors.orange,
        padding: EdgeInsets.symmetric(vertical: 50, horizontal: 100),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "LOGIN HERE",
                  style: TextStyle(fontSize: 35, fontStyle: FontStyle.italic),
                ),
              ],
            ),
            SizedBox(height: 10),
            TextField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(label: Text("Email")),
            ),
            SizedBox(height: 10),
            TextField(
              controller: passwordController,
              obscureText: true,
              keyboardType: TextInputType.visiblePassword,
              decoration: InputDecoration(label: Text("Password")),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () async {
                await authNotifier.login(
                  emailController.text.trim(),
                  passwordController.text.trim(),
                );
              },
              child: Text("Login"),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => SignupScreen()),
          );
        },
      ),
    );
  }
}
