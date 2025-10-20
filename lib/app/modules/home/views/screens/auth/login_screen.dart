import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter/cupertino.dart';
import 'package:uber_shop_app/app/modules/home/controllers/auth_controller.dart';
import 'package:uber_shop_app/app/modules/home/views/screens/auth/register_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authC = Get.put(AuthController()); // inisialisasi controller

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Halaman Login',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                letterSpacing: 4,
              ),
            ),
            const SizedBox(height: 20),

            CircleAvatar(
              radius: 65,
              child: Icon(
                Icons.person,
                size:60,
              ),

            ),
            Stack(
              children: [
                  CircleAvatar(
                    radius:05,
                    child: Icon(
                      Icons.person,
                      size: 60,
                    ),
                  ),
                  Positioned(right:0,
                  top:15,
                  child: Icon(
                    CupertinoIcons.photo,
                  )

                  )
              ],
              ),
            TextFormField(
              controller: authC.emailC,
              decoration: const InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextFormField(
              controller: authC.passC,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Password',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

            // Tombol login
            Obx(() => ElevatedButton(
              onPressed: authC.isLoading.value ? null : authC.login,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueAccent,
                minimumSize: Size(MediaQuery.of(context).size.width - 40, 50),
              ),
              child: authC.isLoading.value
                  ? const CircularProgressIndicator(color: Colors.white)
                  : const Text(
                      'Login',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        letterSpacing: 4,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
            )),

            const SizedBox(height: 10),
            InkWell(
              onTap: () => Get.to(() => const RegisterScreen()),
              child: const Text(
                'Need an account?',
                style: TextStyle(
                  color: Color.fromARGB(255, 57, 224, 247),
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
