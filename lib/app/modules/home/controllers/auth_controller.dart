import 'dart:math';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:image_picker/image_picker.dart';

class AuthController extends GetxController {
  final FirebaseAuth auth = FirebaseAuth.instance;
  final FirebaseFirestore firestore = FirebaseFirestore.instance;
  final FirebaseStorage storage = FirebaseStorage.instance;

  final emailC = TextEditingController();
  final passC = TextEditingController();
  
  final Rx<Uint8List?> image = Rx<Uint8List?>(null);
  var isLoading = false.obs;

  Stream<User?> get streamAuthStatus => auth.authStateChanges();

  // 🔹 Ambil gambar dari kamera / galeri
  Future<Uint8List?> pickProfileImage(ImageSource source) async {
    try {
      final picker = ImagePicker();
      final XFile? file = await picker.pickImage(source: source, imageQuality: 80);
      if (file == null) return null;
      final bytes = await file.readAsBytes();
      image.value = bytes;
      return bytes;
    } catch (e) {
      Get.snackbar("Error", "Gagal mengambil gambar: $e");
      return null;
    }
  }

  // 🔹 Upload gambar ke Firebase Storage
  Future<String?> uploadProfileImage(Uint8List imageFile, String uid) async {
    try {
      final ref = storage.ref().child('profile_images/profile_${uid}_${Random().nextInt(9999)}.jpg');
      final uploadTask = await ref.putData(imageFile);
      return await uploadTask.ref.getDownloadURL();
    } catch (e) {
      Get.snackbar("Error", "Gagal upload gambar: $e");
      return null;
    }
  }

  // 🔹 REGISTER
  Future<void> registerWithImage({
    required String email,
    required String password,
    required Uint8List? profileImage,
  }) async {
    if (profileImage == null) {
      Get.snackbar("Error", "Silakan pilih foto profil terlebih dahulu");
      return;
    }

    try {
      isLoading.value = true;
      final userCred = await auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final uid = userCred.user!.uid;
      final photoUrl = await uploadImageToStorage(profileImage);

      await firestore.collection('users').doc(uid).set({
        'uid': uid,
        'email': email,
        'photoUrl': photoUrl,
        'createdAt': FieldValue.serverTimestamp(),
      });

      Get.snackbar("Berhasil", "Akun berhasil dibuat!");
      Get.offAllNamed('/index'); // ✅ langsung ke IndexScreen
    } on FirebaseAuthException catch (e) {
      Get.snackbar("Error", e.message ?? "Terjadi kesalahan saat registrasi");
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  // 🔹 LOGIN
  Future<void> login() async {
    if (emailC.text.isEmpty || passC.text.isEmpty) {
      Get.snackbar("Error", "Email dan password wajib diisi");
      return;
    }

    try {
      isLoading.value = true;
      await auth.signInWithEmailAndPassword(
        email: emailC.text.trim(),
        password: passC.text.trim(),
      );  
      Get.offAllNamed('/index'); // ✅ langsung ke IndexScreen
    } on FirebaseAuthException catch (e) {
      Get.snackbar("Login Gagal", e.message ?? "Terjadi kesalahan");
    } finally {
      isLoading.value = false;
    }
  }

  // 🔹 LOGOUT
  Future<void> logout() async {
    await auth.signOut();
    Get.offAllNamed('/login');
  }

  @override
  void onClose() {
    emailC.dispose();
    passC.dispose();
    super.onClose();
  }

  Future<String> uploadImageToStorage(Uint8List file) async {
  try {
    String fileId = DateTime.now().millisecondsSinceEpoch.toString();
    Reference ref = FirebaseStorage.instance.ref().child('profilePics/$fileId.jpg');
    UploadTask uploadTask = ref.putData(file);
    TaskSnapshot snap = await uploadTask;
    String downloadUrl = await snap.ref.getDownloadURL();
    return downloadUrl;
  } catch (e) {
    throw Exception("Gagal upload gambar: $e");
  }
}

}
