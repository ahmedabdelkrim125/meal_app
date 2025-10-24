import 'package:flutter/material.dart';
import 'package:test_app/features/on_boarding/ui/view/Widgets/on_boarding_screen_body.dart';

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: OnBoardingScreenBody(),
    );
  }
}
