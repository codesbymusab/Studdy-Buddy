import 'package:flutter/material.dart';
import 'package:studdy_buddy/utils/constants/colors.dart';

class FormElevatedButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  const FormElevatedButton({
    super.key,
    required this.onPressed,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primaryColorLight,
        overlayColor: AppColors.primaryColorDark,
      ),
      onPressed: onPressed,
      child: Text(
        label,
        style: Theme.of(
          context,
        ).textTheme.labelMedium!.apply(color: Colors.white),
      ),
    );
  }
}
