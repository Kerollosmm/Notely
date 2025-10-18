import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notely/blocs/auth/auth_bloc.dart';
import 'package:notely/blocs/auth/auth_event.dart';
import 'package:notely/blocs/auth/auth_state.dart';
import 'package:notely/views/home_view.dart';
import 'package:notely/views/register_view.dart';
import 'package:notely/widgets/button.dart';
import 'package:notely/widgets/custom_field.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool isSecure = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF),
      body: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthAuthenticated) {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (context) => const HomeView()),
            );
          } else if (state is AuthError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
        },
        child: BlocBuilder<AuthBloc, AuthState>(
          builder: (context, state) {
            if (state is AuthLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            return SafeArea(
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
                          controller: emailController,
                          labelText: 'Email',
                          onTap: null,
                          isSecure: false,
                        ),
                        const SizedBox(height: 20),
                        CustomField(
                          controller: passwordController,
                          labelText: 'Password',
                          isSecure: isSecure,
                          onTap: () {
                            setState(() {
                              isSecure = !isSecure;
                            });
                          },
                        ),
                        const SizedBox(height: 20),
                        Button(
                          text: 'LogIn',
                          ontap: () {
                            final email = emailController.text;
                            final password = passwordController.text;
                            if (email.isNotEmpty && password.isNotEmpty) {
                              context.read<AuthBloc>().add(
                                    AuthLoginRequested(
                                      email: email,
                                      password: password,
                                    ),
                                  );
                            }
                          },
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (context) => const RegisterView(),
                              ),
                            );
                          },
                          child: const Text('Don\'t have an account? Register here.'),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}