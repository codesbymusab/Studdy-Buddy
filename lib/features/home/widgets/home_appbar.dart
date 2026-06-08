import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';
import 'package:studdy_buddy/utils/constants/image_strings.dart';
import 'package:studdy_buddy/utils/device/device_utility.dart';

class HomeAppbar extends StatelessWidget {
  const HomeAppbar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 50,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(
          icon: SvgPicture.asset(
            ImageStrings.menuIcon,
            width: 25,
            height: 25,
            colorFilter: ColorFilter.mode(
              DeviceUtils.isDarkMode(context) ? Colors.white : Colors.black,
              BlendMode.srcIn,
            ),
          ),
          onPressed: () {
            ZoomDrawer.of(context)!.toggle();
          },
        ),

        Text('Home', style: Theme.of(context).textTheme.headlineLarge),
        IconButton(
          icon: Icon(Icons.settings, size: 35),
          onPressed: () {
            Scaffold.of(context).openEndDrawer();
          },
        ),
      ],
    );
  }
}
