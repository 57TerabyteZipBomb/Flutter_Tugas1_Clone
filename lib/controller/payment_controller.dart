import 'package:flutter_project_1/pages/payment_page.dart';
import 'package:flutter_project_1/services/midtrans_services.dart';
import 'package:get/get.dart';

class PaymentController extends GetxController {
  void buyTicket(String movieTitle, int price) async {
    String? token = await MidtransService.getSnapToken(movieTitle, price);

    if (token != null) {
      Get.to(() => PaymentPage(snapToken: token));
    } else {
      Get.snackbar("Error", "Gagal inisialisasi pembayaran");
    }
  }
}
