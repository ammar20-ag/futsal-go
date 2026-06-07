import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';

class LoginScreen
    extends StatelessWidget {

  const LoginScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: Center(

        child: ElevatedButton(

          onPressed: () async {

            await context
                .read<AuthProvider>()
                .signIn();
          },

          child: const Text(
            "Login Google",
          ),
        ),
      ),
    );
  }
}