import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:test_app/core/constant/custom_button.dart';
import 'package:test_app/core/constant/custom_snackbar.dart';
import 'package:test_app/core/constant/custom_text_form_field.dart';
import 'package:test_app/core/constant/loading_dialog.dart';
import 'package:test_app/core/router/routes_names.dart';
import 'package:test_app/core/services/firebase_service.dart';
import 'package:test_app/core/themes/colors_style.dart';
import 'package:test_app/core/themes/text_style.dart';
import 'package:test_app/features/auth/viewmodel/auth_cubit.dart';

class LoginScreenBody extends StatefulWidget {
  const LoginScreenBody({super.key});

  @override
  State<LoginScreenBody> createState() => _LoginScreenBodyState();
}

class _LoginScreenBodyState extends State<LoginScreenBody> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthCubit(FirebaseService()),
      child: SafeArea(
        child: Scaffold(
          backgroundColor: AppColors.primaryTeal,
          body: BlocConsumer<AuthCubit, AuthState>(
            listener: (context, state) {
              if (state is AuthLoading) {
                LoadingDialog.show(context, message: 'Logging in...');
              } else {
                LoadingDialog.hide(context);

                if (state is AuthSuccess) {
                  CustomSnackBar.showSuccess(context, "Login successful!");
                  context.go(Routes.home);
                } else if (state is AuthFailure) {
                  CustomSnackBar.showError(context, state.message);
                }
              }
            },
            builder: (context, state) {
              return Form(
                key: _formKey,
                child: Center(
                  child: ListView(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 20),
                    children: [
                      Text(
                        'Login',
                        style: AppTextStyles.stylePoppinsSemiBold
                            .copyWith(fontSize: 22),
                      ),
                      const SizedBox(height: 20),
                      Text('Email', style: AppTextStyles.stylePoppinsMedium),
                      CustomTextFormField(
                        controller: _emailController,
                        hintText: 'Enter your email',
                        prefixIcon: Icons.email_rounded,
                        keyboardType: TextInputType.emailAddress,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your email';
                          } else if (!value.contains('@') ||
                              !value.contains('.')) {
                            return 'Enter a valid email';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      Text('Password', style: AppTextStyles.stylePoppinsMedium),
                      CustomTextFormField(
                        controller: _passwordController,
                        hintText: 'Enter your password',
                        prefixIcon: Icons.key_rounded,
                        isPassword: true,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your password';
                          } else if (value.length < 6) {
                            return 'Password must be at least 6 characters';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 20),
                      CustomButton(
                        text: 'Login',
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            context.read<AuthCubit>().login(
                                  email: _emailController.text.trim(),
                                  password: _passwordController.text.trim(),
                                );
                          }
                        },
                      ),
                      const SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Don't have an account?",
                            style: AppTextStyles.stylePoppinsMedium
                                .copyWith(color: Colors.white70),
                          ),
                          TextButton(
                            onPressed: () {
                              context.push(Routes.register);
                            },
                            child: const Text(
                              'Sign Up',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
