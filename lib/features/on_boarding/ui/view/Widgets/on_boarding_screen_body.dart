import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:test_app/core/assets.dart';
import 'package:test_app/core/router/routes_names.dart';
import 'package:test_app/core/themes/colors_style.dart';
import 'package:test_app/core/themes/text_style.dart';

class OnBoardingScreenBody extends StatelessWidget {
  const OnBoardingScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryTeal,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Image.asset(Assets.assetsImagesPhoto),
            const SizedBox(height: 20),
            Text(
              'Help your path to health goals with happiness',
              textAlign: TextAlign.center,
              style: AppTextStyles.styleSofia28.copyWith(
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 100),
            GestureDetector(
              onTap: () => context.push(Routes.login),
              child: Container(
                width: 327,
                height: 54,
                decoration: BoxDecoration(
                  color: AppColors.deepTeal,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Center(
                  child: Text(
                    'Start',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
