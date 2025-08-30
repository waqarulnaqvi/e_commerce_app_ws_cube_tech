import 'package:e_commerce_app/data/remote/helper/api_helper.dart';
import 'package:e_commerce_app/data/remote/repository/user_repo.dart';
import 'package:e_commerce_app/ui/authentication/bloc/user_bloc.dart';
import 'package:e_commerce_app/utils/constants/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ecommerce App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      routes: AppRoutes.mRoutes,
      initialRoute: AppRoutes.splash,
    );
  }
}
