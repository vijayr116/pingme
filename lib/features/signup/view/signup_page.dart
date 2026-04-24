import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ping_me/features/signup/bloc/signup_bloc.dart';
import 'package:ping_me/features/signup/bloc/signup_event.dart';
import 'package:ping_me/features/signup/bloc/signup_state.dart';
import 'package:ping_me/features/signup/repo/signup_repository.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Signup")),
      body: BlocProvider(
        create: (_) => SignupBloc(repository: SignupRepository()),
        child: BlocConsumer<SignupBloc, SignupState>(
          listener: (context, state) {
            if (state.status == SignupStatus.success) {
              Navigator.pushReplacementNamed(context, '/login');
            }

            if (state.status == SignupStatus.failure) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.errorMessage ?? "Signup Failed")),
              );
            }
          },
          builder: (context, state) {
            return Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextField(
                    controller: emailController,
                    decoration: const InputDecoration(
                      hintText: "Email",
                      border: OutlineInputBorder(),
                    ),
                  ),

                  const SizedBox(height: 15),

                  TextField(
                    controller: passwordController,
                    obscureText: true,
                    decoration: const InputDecoration(
                      hintText: "Password",
                      border: OutlineInputBorder(),
                    ),
                  ),

                  const SizedBox(height: 20),

                  state.status == SignupStatus.loading
                      ? const CircularProgressIndicator()
                      : ElevatedButton(
                          onPressed: () {
                            context.read<SignupBloc>().add(
                              SignupButtonPressed(
                                email: emailController.text,
                                password: passwordController.text,
                              ),
                            );
                          },
                          child: const Text("Signup"),
                        ),

                  const SizedBox(height: 10),

                  TextButton(
                    onPressed: () {
                      context.push('/login'); // ✅ correct
                    },
                    child: const Text("Already have account? Login"),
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
