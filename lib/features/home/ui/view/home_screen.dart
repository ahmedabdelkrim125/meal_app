import 'package:flutter/material.dart';
import 'package:test_app/core/assets.dart';
import 'package:test_app/core/themes/colors_style.dart';
import 'package:test_app/core/themes/text_style.dart';
import 'package:test_app/features/home/ui/view/Widgets/home_screen_body.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () {},
            icon: Image.asset(Assets.assetsImagesBuy),
          )
        ],
        title: Row(
          children: [
            IconButton(
              onPressed: () {},
              icon: Image.asset(Assets.assetsImagesSun),
            ),
            Text(
              'Good Morning',
              style: AppTextStyles.styleSofia14Regular.copyWith(
                color: AppColors.primaryDark,
              ),
            )
          ],
        ),
      ),
      body: HomeScreenBody(),
    );
  }
}
