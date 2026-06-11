import 'package:flutter/material.dart';
import 'package:studdy_buddy/utils/helpers/color_getters.dart';

class AppBackButton extends StatelessWidget {
  final VoidCallback? onTap;
  const AppBackButton({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      style: IconButton.styleFrom(
        backgroundColor: Colors.white,
        foregroundColor: primaryColor(context),
      ),
      onPressed:
          onTap ??
          () {
            Navigator.pop(context);
          },
      icon: Icon(Icons.arrow_back, size: 30),
    );
  }
}
