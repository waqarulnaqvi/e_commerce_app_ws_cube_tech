import 'dart:async';
import 'package:e_commerce_app/utils/constants/app_constants.dart';
import 'package:e_commerce_app/utils/constants/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    /// maintain session
    _navigateToHomeOrSplash();
  }

  Future<void> _navigateToHomeOrSplash() async {
    Timer(Duration(seconds: 2), () async {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String token = prefs.getString(AppConstants.prefUserToken) ?? "";

      String navigateToName = AppRoutes.login;
      if (token.isNotEmpty) {
        navigateToName = AppRoutes.dashboard;
      }
      if(!mounted) return; // Check if the widget is still mounted before navigating
      Navigator.pushReplacementNamed(context, navigateToName);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF1E88E5),
      body: Center(
        child: Image.asset("assets/images/vertical_logo.png", scale: 3),
      ),
    );
  }
}
