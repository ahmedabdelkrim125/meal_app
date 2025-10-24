import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_app/core/router/app_router.dart';
import 'package:test_app/core/services/firebase_service.dart';
import 'package:test_app/features/auth/viewmodel/auth_cubit.dart';
import 'package:test_app/features/home/viewmodel/home_cubit.dart';
import 'package:test_app/firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.android);
  
  FirebaseService firebaseService = FirebaseService();
  firebaseService.meal();
  
  runApp(TestApp(firebaseService: firebaseService));
}

class TestApp extends StatelessWidget {
  const TestApp({super.key, required this.firebaseService});

  final FirebaseService firebaseService;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => AuthCubit(firebaseService),
        ),
        BlocProvider(
          create: (context) => HomeCubit(firebaseService)..getMeals(),
        ),
      ],
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        routerConfig: appRouter,
      ),
    );
  }
}
