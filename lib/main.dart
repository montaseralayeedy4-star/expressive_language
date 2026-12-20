import 'package:expressive_language/screens/categories_screen.dart';
import 'package:expressive_language/screens/home_screen.dart';
import 'package:expressive_language/screens/imitation_activity_screen.dart';
import 'package:expressive_language/screens/splash_screen.dart';
import 'package:expressive_language/shared/app_strings.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/get_navigation.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: AppStrings.appName,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      initialRoute: '/splash', // Set the initial route
      getPages: [
        GetPage(name: '/splash', page: () => const SplashScreen()),
        GetPage(name: '/home', page: () => HomeScreen()),
        GetPage(
            name: '/imitation', page: () => const ImitationActivityScreen()),
        GetPage(name: '/categories', page: () => CategoriesScreen()),
      ],
    );
  }
}
