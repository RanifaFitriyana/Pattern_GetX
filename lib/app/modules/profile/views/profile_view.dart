import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/profile_controller.dart';

class ProfileView extends GetView<ProfileController> {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Profile Page")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Gambar
            CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage('assets/images/profile.jpg'),
            ),

            const SizedBox(height: 20),

            // Data diri
            Obx(() => Text(
                  "Nama: ${controller.nama}",
                  style: TextStyle(fontSize: 18),
                )),
            Obx(() => Text(
                  "NIM: ${controller.nim}",
                  style: TextStyle(fontSize: 18),
                )),
            Obx(() => Text(
                  "Jurusan: ${controller.jurusan}",
                  style: TextStyle(fontSize: 18),
                )),
          ],
        ),
      ),
    );
  }
}