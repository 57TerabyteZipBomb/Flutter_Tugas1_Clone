import 'package:flutter/material.dart';
import 'package:flutter_project_1/controller/flim_controller.dart';
import 'package:flutter_project_1/controller/payment_controller.dart';
import 'package:flutter_project_1/routes/routes.dart';
import 'package:flutter_project_1/widgets/film_card.dart';
import 'package:get/get.dart';

class FilmPage extends GetView<FilmController> {
  FilmPage({super.key});

  final paymentController = Get.put(PaymentController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Now Showing"),
        centerTitle: true,
        backgroundColor: Colors.blue.shade600,
        elevation: 2,
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color.fromARGB(255, 184, 255, 176),
        onPressed: () => Get.toNamed(AppRoutes.addfilm),
        child: const Icon(Icons.add),
      ),
      body: Obx(() {
        if (controller.films.isEmpty) {
          return _buildEmptyState();
        }

        return LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            final isMobile = width < 600;
            final isTablet = width >= 600 && width < 1024;

            return GridView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: controller.films.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: isMobile ? 1 : (isTablet ? 2 : 3),
                childAspectRatio: isMobile ? 0.8 : 0.8,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              itemBuilder: (_, index) => FilmCard(
                film: controller.films[index],
                onDelete: () =>
                    controller.deleteFilm(controller.films[index].id),
                onEdit: () => Get.toNamed(
                  AppRoutes.addfilm,
                  arguments: controller.films[index],
                ),
                onBuy: () => paymentController.buyTicket(
                  controller.films[index].name,
                  controller.films[index].price,
                ),
              ),
            );
          },
        );
      }),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.movie_creation_outlined,
            size: 90,
            color: Colors.blue.shade200,
          ),
          const SizedBox(height: 12),
          const Text(
            "No films available",
            style: TextStyle(fontSize: 18, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
