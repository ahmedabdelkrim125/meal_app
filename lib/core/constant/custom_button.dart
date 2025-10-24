import 'package:flutter/material.dart';
import 'package:test_app/core/themes/colors_style.dart';
import 'package:test_app/core/themes/text_style.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.deepTeal,
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
      ),
      child: Text(
        text,
        style: AppTextStyles.stylePoppinsSemiBold.copyWith(
          color: Colors.white,
        ),
      ),
    );
  }
}
