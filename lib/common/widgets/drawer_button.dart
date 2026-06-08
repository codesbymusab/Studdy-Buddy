import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:studdy_buddy/utils/device/device_utility.dart';

class MenuDrawerButton extends StatelessWidget {
  final String buttonLabel;
  final String icon;
  final String route;
  const MenuDrawerButton({
    super.key,
    required this.buttonLabel,
    required this.icon,
    required this.route,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: ListTile(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(20),
        ),
        leading: SvgPicture.asset(
          icon,
          height: 20,
          width: 20,
          colorFilter: ColorFilter.mode(
            DeviceUtils.isDarkMode(context) ? Colors.white : Colors.black,
            BlendMode.srcIn,
          ),
        ),
        title: Text(
          buttonLabel,
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        onTap: () async {
          switch (buttonLabel) {
            case 'Contact':
              await DeviceUtils.makePhonecall(route);
            case 'Email':
              await DeviceUtils.sendMail(route);
            case 'Website':
              await DeviceUtils.openWebsite(route);
            case 'Github':
              await DeviceUtils.openWebsite(route);
          }
        },
      ),
    );
  }
}
