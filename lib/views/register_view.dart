import 'package:flutter/material.dart';
import 'package:notely/services/Auth/auth_service.dart';
import 'package:notely/widgets/button.dart';
import 'package:notely/widgets/custom_field.dart';

class RegisterView extends StatefulWidget {
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  late final TextEditingController _email;
  late final TextEditingController _password;
  bool isSecure = true;

  @override
  void initState() {
    _email = TextEditingController();
    _password = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void toggleIsSecure() {
    setState(() {
      isSecure = !isSecure;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Register')),
      backgroundColor: const Color(0xFFFFFFFF),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(23),
            child: Column(
              children: [
                const SizedBox(height: 20),
                const Text(
                  "Create Account",
                  style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Enter your details to register',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
                ),
                const SizedBox(height: 40),
                CustomField(
                  controller: _email,
                  labelText: 'Email',
                  onTap: null,
                  isSecure: false,
                ),
                const SizedBox(height: 20),
                CustomField(
                  controller: _password,
                  labelText: 'Password',
                  isSecure: isSecure,
                  onTap: toggleIsSecure,
                ),
                const SizedBox(height: 20),
                Button(
                  text: 'Register',
                  ontap: () async {
                    final email = _email.text;
                    final password = _password.text;
                    try {
                      await AuthService.firebase().createUser(
                        email: email,
                        password: password,
                      );
                      if (context.mounted) {
                        Navigator.of(context).pop(); // Go back to login after registration
                      }
                    } catch (e) {
                      // TODO: Handle error
                      print(e);
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
