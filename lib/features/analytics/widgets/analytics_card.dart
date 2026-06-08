import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class AnalyticsCard extends StatelessWidget {
  final double? width;
  final Color color;
  final Text title;
  final Text content;
  final SvgPicture? svg;
  final Icon icon;
  final TextButton? button;
  const AnalyticsCard({
    super.key,
    this.width,
    required this.color,
    required this.title,
    required this.content,
    required this.icon,
    this.svg,
    this.button,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? 120,
      child: Card(
        shape: RoundedRectangleBorder(
          side: BorderSide(color: Colors.white, width: 1.5),
          borderRadius: BorderRadiusGeometry.circular(12),
        ),
        color: color,
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            spacing: 4,
            children: [title, content, button ?? (svg ?? icon)],
          ),
        ),
      ),
    );
  }
}
