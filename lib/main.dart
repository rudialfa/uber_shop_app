import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart'; // pastikan file ini ada
import 'package:uber_shop_app/app/modules/home/controllers/auth_controller.dart';
import 'package:uber_shop_app/app/modules/home/views/screens/auth/login_screen.dart';
import 'package:uber_shop_app/app/modules/home/views/screens/auth/index_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ✅ Gunakan opsi Firebase agar support Web / Android / iOS
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // ✅ Register AuthController secara global
  Get.put(AuthController());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Uber Shop App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
        useMaterial3: true,
      ),
      initialRoute: '/',
      getPages: [
        GetPage(name: '/', page: () => const RootPage()),
        GetPage(name: '/login', page: () => const LoginScreen()),
        GetPage(name: '/index', page: () => const IndexScreen()),
      ],
      defaultTransition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 300),
    );
  }
}

class RootPage extends StatelessWidget {
  const RootPage({super.key});

  @override
  Widget build(BuildContext context) {
    final authC = Get.find<AuthController>();

    return StreamBuilder(
      stream: authC.streamAuthStatus,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        // 🔹 Sudah login
        if (snapshot.hasData) {
          return const IndexScreen();
        }

        // 🔹 Belum login
        return const LoginScreen();
      },
    );
  }
}
