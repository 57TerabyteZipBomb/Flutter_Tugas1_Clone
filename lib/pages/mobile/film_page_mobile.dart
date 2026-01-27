import 'package:flutter/material.dart';
import 'package:flutter_project_1/controller/flim_controller.dart';
import 'package:flutter_project_1/controller/payment_controller.dart';
import 'package:flutter_project_1/routes/routes.dart';
import 'package:flutter_project_1/widgets/film_card_mobile.dart';
import 'package:flutter_project_1/widgets/empty_state.dart';
import 'package:get/get.dart';

class FilmPageMobile extends StatelessWidget {
  FilmPageMobile({super.key});

  final FilmController filmController = Get.find<FilmController>();
  final PaymentController paymentController = Get.find<PaymentController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text(
          "Now Showing",
          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue.shade600,
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.green.shade600,
        onPressed: () => Get.toNamed(AppRoutes.addfilm),
        icon: const Icon(Icons.add),
        label: const Text('Add Film'),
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

        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: filmController.films.length,
          itemBuilder: (context, index) {
            final film = filmController.films[index];

            return Dismissible(
              key: ValueKey(film.id),
              direction: DismissDirection.endToStart,
              background: Container(
                alignment: Alignment.centerRight,
                padding: const EdgeInsets.only(right: 20),
                color: Colors.red,
                child: const Icon(Icons.delete, color: Colors.white),
              ),
              onDismissed: (_) {
                filmController.deleteFilm(film.id);
              },
              child: GestureDetector(
                onTap: () => Get.toNamed(
                  AppRoutes.addfilm,
                  arguments: film,
                ),
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: FilmCardMobile(
                    film: film,
                    onBuy: () => paymentController.buyTicket(
                      film.name,
                      film.price,
                    ),
                  ),
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
