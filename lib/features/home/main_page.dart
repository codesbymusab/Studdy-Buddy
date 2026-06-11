import 'package:flutter/material.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';
import 'package:studdy_buddy/features/home/home_page.dart';
import 'package:studdy_buddy/features/home/menu_page.dart';
import 'package:studdy_buddy/utils/helpers/color_getters.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(gradient: mainGradinet(context)),
        child: ZoomDrawer(
          style: DrawerStyle.defaultStyle,
          mainScreenTapClose: true,
          menuScreen: MenuPage(),
          mainScreen: HomePage(),
          angle: 0.0,
          showShadow: true,
          borderRadius: 50,
          menuBackgroundColor: Colors.white10,

          menuScreenWidth: double.maxFinite,
        ),
      ),
    );
  }
}
