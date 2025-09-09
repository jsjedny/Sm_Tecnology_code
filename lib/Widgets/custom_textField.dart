import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomTextfield extends StatelessWidget {
  final String hint;
  final TextEditingController controller;
  final bool obserText;
  final IconData? sufixIcon;
  final TextInputType keybordType;
  final VoidCallback? onSuffixTap;
  final String? Function(String?)? validator;
  final void Function(String)? onchange;

  const CustomTextfield({
    super.key,
    required this.hint,
    required this.controller,
    this.obserText = false,
    this.sufixIcon,
    this.keybordType = TextInputType.text,
    this.validator,
    this.onSuffixTap,
    this.onchange,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,
      obscureText: obserText,
      keyboardType: keybordType,
      onChanged: onchange,
      decoration: InputDecoration(
        suffixIcon: sufixIcon != null
            ? GestureDetector(onTap: onSuffixTap, child: Icon(sufixIcon))
            : null,
        hintText: hint,
        hintStyle: TextStyle(
          fontSize: 14.sp,
          fontFamily: "Inter",
          fontWeight: FontWeight.w400,
          color: Colors.black.withOpacity(0.5),
        ),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(32.r)),
      ),
    );
  }
}
