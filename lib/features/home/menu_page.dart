import 'package:flutter/material.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart' show ZoomDrawer;
import 'package:provider/provider.dart';
import 'package:studdy_buddy/common/widgets/drawer_button.dart';
import 'package:studdy_buddy/features/authentication/controllers/auth_controller.dart';
import 'package:studdy_buddy/utils/constants/image_strings.dart';
import 'package:studdy_buddy/utils/helpers/color_getters.dart';

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          top: 0,
          right: 0,
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: IconButton(
                icon: Icon(Icons.arrow_back_ios, size: 30),
                onPressed: () {
                  ZoomDrawer.of(context)!.toggle();
                },
              ),
            ),
          ),
        ),
        FutureBuilder(
          future: context.read<AuthServices>().user,
          builder: (context, asyncSnapshot) {
            if (asyncSnapshot.hasData) {
              return SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          'Welcome, ${asyncSnapshot.data!.username}',
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: CircleAvatar(
                          backgroundColor: primaryColor(context),
                          radius: 40,
                          child: Text(
                            asyncSnapshot.data!.username[0].toUpperCase(),
                            style: Theme.of(context).textTheme.headlineLarge!
                                .apply(color: Colors.white),
                          ),
                        ),
                      ),
                      Spacer(),
                      MenuDrawerButton(
                        buttonLabel: 'Contact',
                        icon: ImageStrings.contactIcon,
                        route: '+923068422727',
                      ),
                      MenuDrawerButton(
                        buttonLabel: 'Email',
                        icon: ImageStrings.emailIcon,
                        route: 'muhammadmusab005@gmail.com',
                      ),
                      MenuDrawerButton(
                        buttonLabel: 'Github',
                        icon: ImageStrings.githubIcon,
                        route: 'https://github.com/codesbymusab/Flutter',
                      ),

                      MenuDrawerButton(
                        buttonLabel: 'Website',
                        icon: ImageStrings.websiteIcon,
                        route: 'https://github.com/codesbymusab/Flutter',
                      ),

                      Spacer(flex: 4),
                      MenuDrawerButton(
                        buttonLabel: 'Logout',
                        icon: ImageStrings.signoutIcon,
                        route: '',
                      ),
                    ],
                  ),
                ),
              );
            } else {
              return Padding(padding: EdgeInsetsGeometry.all(0));
            }
          },
        ),
      ],
    );
  }
}
