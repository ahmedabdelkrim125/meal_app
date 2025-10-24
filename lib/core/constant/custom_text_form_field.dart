import 'package:flutter/material.dart';
import 'package:test_app/core/themes/colors_style.dart';

class CustomTextFormField extends StatefulWidget {
  // 1. حولناه لـ StatefulWidget
  final String hintText;
  final IconData? prefixIcon;
  final TextInputType? keyboardType;
  final bool isPassword;
  final TextEditingController? controller;
  final String? Function(String?)? validator;

  const CustomTextFormField({
    super.key,
    required this.hintText,
    this.prefixIcon,
    this.keyboardType,
    this.isPassword = false,
    this.controller,
    this.validator,
  });

  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  // 2. متغير عشان نحفظ حالة الباسورد (مخفي ولا ظاهر)
  bool _isObscured = false;

  @override
  void initState() {
    super.initState();
    // 3. أول ما الـ widget يشتغل، بنظبط الحالة الابتدائية
    _isObscured = widget.isPassword;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextFormField(
        controller: widget.controller, // بنستخدم widget. عشان نوصل للمتغيرات
        keyboardType: widget.keyboardType,
        obscureText: _isObscured, // 4. بنستخدم المتغير اللي في الـ State
        validator: widget.validator,
        decoration: InputDecoration(
          hintText: widget.hintText,
          prefixIcon: widget.prefixIcon != null
              ? Icon(widget.prefixIcon, color: AppColors.greyBorderColor)
              : null,

          // 5. الإضافة الجديدة هنا
          suffixIcon: widget.isPassword
              ? IconButton(
                  icon: Icon(
                    // بنغير شكل الأيقونة بناءً على الحالة
                    _isObscured ? Icons.visibility_off : Icons.visibility,
                    color: AppColors.greyBorderColor,
                  ),
                  onPressed: () {
                    // 6. لما ندوس، بنغير الحالة بـ setState
                    setState(() {
                      _isObscured = !_isObscured;
                    });
                  },
                )
              : null, // لو مش باسورد، مش هيظهر أيقونة

          hintStyle: const TextStyle(color: AppColors.greyBorderColor),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(
              color: AppColors.greyBorderColor,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(
              color: AppColors.greyBorderColor,
              width: 1.5,
            ),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(
              color: AppColors.greyBorderColor,
              width: 1.5,
            ),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(
              color: AppColors.greyBorderColor,
              width: 1.5,
            ),
          ),
        ),
      ),
    );
  }
}
