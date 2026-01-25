import 'package:flutter/material.dart';
import 'package:flutter_project_1/pages/payment_page.dart';
import 'package:flutter_project_1/services/midtrans_services.dart';
import 'package:get/get.dart';

class PaymentController extends GetxController {
  Future<void> buyTicket(String movieTitle, int price) async {
    try {
      // Show loading dialog
      Get.dialog(
        const Center(
          child: CircularProgressIndicator(),
        ),
        barrierDismissible: false,
      );

      // Fetch token
      String? token = await MidtransService.getSnapToken(movieTitle, price);

      // Close loading dialog safely
      if (Get.isDialogOpen ?? false) {
        Get.back();
      }

      if (token != null && token.isNotEmpty) {
        // Show demo mode message if using demo token
        if (token.startsWith('demo-token')) {
          Get.snackbar(
            "⚠️ Demo Mode",
            "Menggunakan token demo (backend tidak tersedia)",
            snackPosition: SnackPosition.TOP,
            backgroundColor: Colors.orange,
            colorText: Colors.white,
            duration: const Duration(seconds: 2),
          );
        }
        
        Get.to(() => PaymentPage(snapToken: token));
      } else {
        Get.snackbar(
          "Error",
          "Gagal mendapatkan token pembayaran",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
          duration: const Duration(seconds: 3),
        );
      }
    } catch (e) {
      // Close loading dialog safely
      try {
        if (Get.isDialogOpen ?? false) {
          Get.back();
        }
      } catch (dialogError) {
        // Dialog might not be open, ignore
      }
      
      String errorMsg = e.toString();
      if (errorMsg.contains('Connection timeout') || errorMsg.contains('timeout')) {
        errorMsg = 'Koneksi timeout - Backend tidak bisa diakses';
      } else if (errorMsg.contains('Connection refused')) {
        errorMsg = 'Koneksi ditolak - Backend server tidak berjalan';
      }
      
      Get.snackbar(
        "Error Koneksi",
        errorMsg,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        duration: const Duration(seconds: 4),
        maxWidth: 400,
      );
    }
  }
}
