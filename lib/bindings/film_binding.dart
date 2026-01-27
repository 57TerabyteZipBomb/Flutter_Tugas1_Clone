import 'package:flutter_project_1/controller/addfilm_controller.dart';
import 'package:flutter_project_1/controller/flim_controller.dart';
import 'package:flutter_project_1/controller/payment_controller.dart';
import 'package:get/get.dart';

class FilmBindings extends Bindings {

  @override
  void dependencies() {
    Get.lazyPut<FilmController>(() => FilmController());
    Get.lazyPut<AddFilmController>(() => AddFilmController());
    Get.lazyPut<PaymentController>(() => PaymentController());
  }

}