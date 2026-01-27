import 'package:flutter/material.dart';
import 'package:flutter_project_1/controller/flim_controller.dart';
import 'package:flutter_project_1/controller/payment_controller.dart';
import 'package:flutter_project_1/routes/routes.dart';
import 'package:flutter_project_1/widgets/film_card_widescreen.dart';
import 'package:flutter_project_1/widgets/empty_state.dart';
import 'package:get/get.dart';

class FilmPageWidescreen extends StatelessWidget {
  FilmPageWidescreen({super.key});

  final filmController = Get.find<FilmController>();
  final paymentController = Get.find<PaymentController>();

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    int crossAxisCount = 3;
    if (screenWidth >= 1600) {
      crossAxisCount = 5;
    } else if (screenWidth >= 1300) {
      crossAxisCount = 4;
    }

    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: const Text(
          "Now Showing",
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue.shade600,
        actions: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: FloatingActionButton.extended(
              backgroundColor: Colors.green.shade600,
              onPressed: () => Get.toNamed(AppRoutes.addfilm),
              icon: const Icon(Icons.add),
              label: const Text('Add Film'),
            ),
          ),
        ],
      ),
      body: Obx(() {
        if (filmController.films.isEmpty) {
          return EmptyState(
            icon: Icons.movie_creation_outlined,
            title: "No films available",
            subtitle: "Add a new film to get started",
            buttonText: "Add Film",
            onPressed: () => Get.toNamed(AppRoutes.addfilm),
          );
        }

        return GridView.builder(
          padding: const EdgeInsets.all(24),
          itemCount: filmController.films.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            childAspectRatio: 0.50,
            crossAxisSpacing: 24,
            mainAxisSpacing: 24,
          ),
          itemBuilder: (context, index) {
            final film = filmController.films[index];

            return FilmCardWidescreen(
              film: film,
              onDelete: () => filmController.deleteFilm(film.id),
              onEdit: () => Get.toNamed(
                AppRoutes.addfilm,
                arguments: film,
              ),
              onBuy: () => paymentController.buyTicket(
                film.name,
                film.price,
              ),
            );
          },
        );
      }),
    );
  }
}
