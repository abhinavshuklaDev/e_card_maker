import 'dart:io';

import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:e_card_maker/card/card_view.dart';
import 'package:e_card_maker/user/DashboardScreen/about_us.dart';
import 'package:e_card_maker/user/DashboardScreen/dashboard_screen.dart';
import 'package:e_card_maker/user/DashboardScreen/send_feedback.dart';
import 'package:e_card_maker/card/MyCard/card_profile_page.dart';
import 'package:e_card_maker/user/Profile/Pages/profile_page.dart';
import 'package:e_card_maker/user/login_ui/ui/login_page.dart';
import 'package:flutter/material.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:page_transition/page_transition.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'card/card_page.dart';
import 'card/ShareCard/geo-fencing.dart';

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}

void main() async {
  HttpOverrides.global = MyHttpOverrides();
  WidgetsFlutterBinding.ensureInitialized();
  SharedPreferences prefs = await SharedPreferences.getInstance();

  runApp(MyApp(token: prefs.get('jwt'),));
}

class MyApp extends StatelessWidget {
  final token;
  MyApp({@required this.token, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'splash screen',
      home: AnimatedSplashScreen.withScreenFunction(
          backgroundColor: const Color.fromRGBO(250, 95, 85, 1.0),
          splash: 'assets/images/logo.png',
          screenFunction: () async {
            if(token == null){
              return const LoginPage();
            }else
            if(JwtDecoder.isExpired(token)==false) {
              return DashboardScreen(token: token);
            }else{
              return const LoginPage();
            }
          },
          splashTransition: SplashTransition.fadeTransition,
          pageTransitionType: PageTransitionType.rightToLeft),
      initialRoute: 'Loginpage',
      routes: {
        'LoginPage': (context) => const LoginPage(),
        'DashboardScreen': (context) => const DashboardScreen(
              token: 'jwt',
            ),
        'ProfilePage': (context) => const ProfilePage(),
        'AboutusPage': (context) => const AboutusPage(),
        'SendFeedbackPage': (context) => const SendFeedbackPage(),
        'CreateCardButtonPage': (context) => const CardPage(),
        'MyCard': (context) => const CardProfilePage(),
        'CardView': (context) => const CardView(),
        'GeoFencing': (context) => const GeofenchingSharing()
      },
    );
  }
}
