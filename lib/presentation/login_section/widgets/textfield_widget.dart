import 'package:alwathba_ios_app/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

class TextfieldWidgets extends StatefulWidget {
  final TextEditingController controller;
  final String hintText;
  final ValueChanged<String>? onChanged;
  final Widget? prefixIcon;
  final bool isPassword;
  final TextInputType keyboardType;

  const TextfieldWidgets({
    super.key,
    required this.controller,
    this.hintText = "",
    this.onChanged,
    this.prefixIcon,
    this.isPassword = false,
    this.keyboardType = TextInputType.text,
  });

  @override
  State<TextfieldWidgets> createState() => _TextfieldWidgetsState();
}

class _TextfieldWidgetsState extends State<TextfieldWidgets> {
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: widget.controller,
      keyboardType: widget.keyboardType,
      obscureText: widget.isPassword ? _obscureText : false,
      decoration: InputDecoration(
        labelStyle: TextStyle(fontFamily: 'noto serif'),
        hintText: widget.hintText,
        hintStyle: TextStyle(
            color: Colors.grey[500], fontSize: 14, fontFamily: 'noto serif'),
        prefixIcon: widget.prefixIcon ??
            Icon(
              Icons.email_outlined,
              color: AppColors.green,
            ),
        suffixIcon: widget.isPassword
            ? IconButton(
                onPressed: () {
                  setState(() {
                    _obscureText = !_obscureText;
                  });
                },
                icon: Icon(
                  _obscureText
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  color: Colors.grey,
                ),
              )
            : null,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: Colors.grey.shade400,
            width: 1.2,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: AppColors.buttonColor,
            width: 1.5,
          ),
        ),
        filled: true,
        fillColor: Colors.grey.shade100,
      ),
      onChanged: widget.onChanged,
    );
  }
}
