import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_app/core/services/firebase_service.dart';
import 'package:test_app/features/auth/viewmodel/auth_cubit.dart';
import 'package:test_app/core/themes/colors_style.dart';
import 'package:test_app/features/auth/Widgets/register_screen_body.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthCubit(FirebaseService()),
      child: Scaffold(
        backgroundColor: AppColors.primaryTeal,
        body: SafeArea(
          child: RegisterScreenBody(),
        ),
      ),
    );
  }
}
