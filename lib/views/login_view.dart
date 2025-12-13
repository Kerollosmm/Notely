import 'package:flutter/material.dart';
import 'package:notely/services/Auth/auth_service.dart';
import 'package:notely/views/register_view.dart';
import 'package:notely/widgets/button.dart';
import 'package:notely/widgets/custom_field.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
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
      backgroundColor: const Color(0xFFFFFFFF),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 220),
              const Center(
                child: Column(
                  children: [
                    Text(
                      "Welcome Back",
                      style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Please enter your details to sign in',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.all(23),
                child: Column(
                  children: [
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
                      text: 'LogIn',
                      ontap: () async {
                        final email = _email.text;
                        final password = _password.text;
                        try {
                          await AuthService.firebase().logIn(
                            email: email,
                            password: password,
                          );
                        } catch (e) {
                          // TODO: Handle error
                          print(e);
                        }
                      },
                    ),
                    const SizedBox(height: 20),
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => const RegisterView(),
                          ),
                        );
                      },
                      child: const Text('Not registered yet? Register here!'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
