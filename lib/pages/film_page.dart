import 'package:flutter/material.dart';
import 'package:flutter_project_1/controller/flim_controller.dart';
import 'package:flutter_project_1/controller/payment_controller.dart';
import 'package:flutter_project_1/pages/addfilm_page.dart';
import 'package:flutter_project_1/routes/routes.dart';
import 'package:flutter_project_1/widgets/film_card.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class FilmPage extends StatelessWidget {
  FilmPage({super.key});

  final FilmController controller = Get.find<FilmController>();
  final PaymentController paymentController = Get.put(PaymentController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Films"), backgroundColor: Colors.blue),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.toNamed(AppRoutes.addfilm),
        child: const Icon(Icons.add),
        backgroundColor: Colors.blue,
      ),
      body: Obx(() {
        if (controller.films.isEmpty) {
          return const Center(child: Text("No films yet"));
        }
        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: controller.films.length,
          itemBuilder: (context, index) {
            final film = controller.films[index];
            return FilmCard(
              film: film,
              onDelete: () => controller.deleteFilm(film.id),
              onEdit: () => Get.toNamed(AppRoutes.addfilm, arguments: film),
              onBuy: () => paymentController.buyTicket(film.name, film.price),
            );
          },
        );
      }),
    );
  }
}
