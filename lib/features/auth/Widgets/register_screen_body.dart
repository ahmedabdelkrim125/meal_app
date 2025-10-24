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

class RegisterScreenBody extends StatefulWidget {
  const RegisterScreenBody({super.key});

  @override
  State<RegisterScreenBody> createState() => _RegisterScreenBodyState();
}

class _RegisterScreenBodyState extends State<RegisterScreenBody> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _nameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _nameController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthCubit(FirebaseService()),
      child: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is AuthLoading) {
            LoadingDialog.show(context, message: 'Creating account...');
          } else {
            LoadingDialog.hide(context);

            if (state is AuthSuccess) {
              CustomSnackBar.showSuccess(
                  context, 'Account created successfully!');
              context.go(Routes.login);
            } else if (state is AuthFailure) {
              CustomSnackBar.showError(context, state.message);
            }
          }
        },
        builder: (context, state) {
          return SafeArea(
            child: Scaffold(
              backgroundColor: AppColors.primaryTeal,
              body: Form(
                key: _formKey,
                child: ListView(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                  children: [
                    Text(
                      'Create Account',
                      style: AppTextStyles.stylePoppinsSemiBold
                          .copyWith(fontSize: 22),
                    ),
                    const SizedBox(height: 20),
                    Text('Name', style: AppTextStyles.stylePoppinsMedium),
                    CustomTextFormField(
                      controller: _nameController,
                      hintText: 'Enter your name',
                      prefixIcon: Icons.person_3_outlined,
                      keyboardType: TextInputType.name,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your name';
                        } else if (value.length < 3) {
                          return 'Name must be at least 3 characters';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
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
                    const SizedBox(height: 16),
                    Text('Confirm Password',
                        style: AppTextStyles.stylePoppinsMedium),
                    CustomTextFormField(
                      controller: _confirmPasswordController,
                      hintText: 'Confirm your password',
                      prefixIcon: Icons.lock_outline,
                      isPassword: true,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please confirm your password';
                        } else if (value != _passwordController.text) {
                          return 'Passwords do not match';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 20),
                    CustomButton(
                      text: 'Sign Up',
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          context.read<AuthCubit>().signUp(
                                email: _emailController.text.trim(),
                                password: _passwordController.text.trim(),
                                name: _nameController.text.trim(),
                              );
                        }
                      },
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Already have an account?",
                          style: AppTextStyles.stylePoppinsMedium
                              .copyWith(color: Colors.white70),
                        ),
                        TextButton(
                          onPressed: () => context.pop(),
                          child: const Text(
                            'Login',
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
            ),
          );
        },
      ),
    );
  }
}
