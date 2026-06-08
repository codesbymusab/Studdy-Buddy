import 'package:flutter/material.dart';
import 'package:studdy_buddy/utils/device/device_utility.dart';

class HomePageCard extends StatelessWidget {
  final VoidCallback onTap;
  final Icon icon;
  final String text;
  final Color color;
  final Color elevationColor;
  const HomePageCard({
    super.key,
    required this.icon,
    required this.text,
    required this.color,
    required this.onTap,
    required this.elevationColor,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,

        child: SizedBox(
          width: 180,
          height: 120,
          child: Card(
            elevation: 8,
            shadowColor: DeviceUtils.isDarkMode(context)
                ? elevationColor
                : Colors.black,
            color: color,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 8.0,
                vertical: 20,
              ),
              child: Center(
                child: Row(
                  spacing: 10,
                  children: [
                    icon,
                    Text(
                      text,
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
