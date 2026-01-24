import 'package:flutter/material.dart';
import 'package:flutter_project_1/controller/flim_controller.dart';
import 'package:get/get.dart';
import '../models/film_model.dart';

class AddFilmController extends GetxController {
  final nameC = TextEditingController();
  final yearC = TextEditingController();
  final lengthC = TextEditingController();
  final ratingC = TextEditingController();
  final descC = TextEditingController();
  final imageC = TextEditingController();
  final priceC = TextEditingController();

  FilmModel? film;

  @override
  void onInit() {
    super.onInit();

    film = Get.arguments as FilmModel?;

    if (film != null) {
      nameC.text = film!.name;
      yearC.text = film!.year;
      lengthC.text = film!.length;
      ratingC.text = film!.rating;
      descC.text = film!.description;
      imageC.text = film!.imageUrl;
      priceC.text = film!.price.toString();
    }
  }

  void submit() {
    final filmController = Get.find<FilmController>();

    final newFilm = FilmModel(
      id: film?.id ?? "",
      name: nameC.text,
      year: yearC.text,
      length: lengthC.text,
      rating: ratingC.text,
      description: descC.text,
      imageUrl: imageC.text,
      price: int.tryParse(priceC.text) ?? 0,
    );

    if (film == null) {
      filmController.addFilm(newFilm);
    } else {
      filmController.updateFilm(newFilm);
    }

    Get.back();
  }

  @override
  void onClose() {
    nameC.dispose();
    yearC.dispose();
    lengthC.dispose();
    ratingC.dispose();
    descC.dispose();
    imageC.dispose();
    priceC.dispose();
    super.onClose();
  }
}
