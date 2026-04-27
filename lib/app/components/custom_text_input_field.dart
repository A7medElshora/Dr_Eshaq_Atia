import 'package:flutter/material.dart';

import '../app_constants.dart';

class CustomTextInputField extends StatelessWidget {
  final TextEditingController? controller;
  final String hintText, emptyWarningText;
  final TextInputType? keyboardType;
  final Widget? suffixIcon;
  final bool? obscureText, isRequired, isFirstName;
  final String? Function(String?)? validation;

  const CustomTextInputField({
    super.key,
    required this.controller,
    required this.hintText,
    required this.emptyWarningText,

    this.keyboardType,
    this.suffixIcon,
    this.obscureText,
    this.isRequired = true,
    this.isFirstName = false,
    this.validation,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextFormField(
        controller: controller,
        autocorrect: true,
        enableSuggestions: true,
        minLines: 1,
        maxLines: isRequired! ? 1 : 5,
        decoration: InputDecoration(

          contentPadding: const EdgeInsets.all(15),
          suffix: suffixIcon,
          border: outlineInputBorder,
          focusedBorder: outlineInputBorder,
          enabledBorder: outlineInputBorder,
          hintText: hintText,
          label: Text(hintText),
          hintStyle: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 13,
            color: Color(0xFFBABABA),
          ),
        ),
        cursorHeight: 25,
        keyboardType: keyboardType,
        obscureText: obscureText ?? false,
        validator: isRequired!
            ? (v) {
          if (v!.isEmpty) {
            return emptyWarningText;
          }
          if (validation != null) {
            return validation!(v);
          }
          return null;
        }
            : null,
      ),
    );
  }
}

OutlineInputBorder outlineInputBorder = OutlineInputBorder(
  borderSide: BorderSide(width: 1, color: AppConstants.mainColor),
  borderRadius: BorderRadius.circular(15.0),
);
