import 'package:shopeekw/models/user_model.dart';
import 'package:shopeekw/screen/detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shopeekw/controller/bottom_navigation.dart';
import 'screen/splash_screen.dart';
import 'screen/register_screen.dart';
import 'screen/login_screen.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(UserModelAdapter());
  await Hive.openBox<UserModel>('userBox');

  runApp(const ShopeeKW());
}

class ShopeeKW extends StatelessWidget {
  const ShopeeKW({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'shopeekw',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        inputDecorationTheme: const InputDecorationTheme(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(10) 
            ),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            minimumSize: const Size(double.infinity, 50),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10)
            ),
          ),
        ),
      ),
      initialRoute: '/',
      getPages: [
        GetPage(name: '/', page: () => const SplashScreen()),
        GetPage(name: '/register', page: () => const RegisterScreen()),
        GetPage(name: '/login', page: () => const LoginScreen()),
        GetPage(name: '/page', page: () => const BottomNavigation()),
        GetPage(name: '/detail', page: () => const DetailScreen()),
      ]
    );
  }
}