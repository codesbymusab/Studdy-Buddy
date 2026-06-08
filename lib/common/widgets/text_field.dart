import 'package:flutter/material.dart';
import 'package:studdy_buddy/utils/helpers/color_getters.dart';

class AppTextField extends StatelessWidget {
  final TextEditingController controller;
  final TextStyle style;
  final String hintText;
  final bool? readonly;
  const AppTextField({
    super.key,
    required this.controller,
    required this.hintText,
    required this.style,
    this.readonly,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      readOnly: readonly ?? false,
      controller: controller,
      textAlignVertical: TextAlignVertical.top,
      textAlign: TextAlign.left,
      maxLines: null,
      expands: true,
      style: style,
      decoration: InputDecoration(
        contentPadding: EdgeInsets.all(12),
        hintText: hintText,
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: secondaryColor(context)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: secondaryColor(context),
            width: 2,
            strokeAlign: BorderSide.strokeAlignOutside,
          ),
        ),
      ),
      cursorColor: primaryColor(context),
    );
  }
}
