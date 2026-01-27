import 'package:flutter/material.dart';
import 'package:flutter_project_1/controller/addfilm_controller.dart';
import 'package:flutter_project_1/widgets/reusable_textfield.dart';
import 'package:flutter_project_1/widgets/section_title.dart';
import 'package:get/get.dart';

class AddFilmPageMobile extends StatelessWidget {
  AddFilmPageMobile({super.key});

  final controller = Get.find<AddFilmController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: Text(
          controller.film == null ? "Add Film" : "Edit Film",
          style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue.shade600,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              color: Colors.blue.shade50,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Icon(Icons.movie, size: 40, color: Colors.blue.shade600),
                    const SizedBox(height: 8),
                    Text(
                      controller.film == null ? "Add a New Film" : "Edit Film Details",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue.shade700,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),
            const SectionTitle(title: "Film Information"),

            ReusableTextField(
              controller: controller.nameC,
              label: "Film Name",
              icon: Icons.movie,
              isRequired: true,
            ),
            const SizedBox(height: 12),
            ReusableTextField(
              controller: controller.yearC,
              label: "Year",
              icon: Icons.calendar_today,
              keyboardType: TextInputType.number,
              isRequired: true,
            ),
            const SizedBox(height: 12),
            ReusableTextField(
              controller: controller.ratingC,
              label: "Rating (0-10)",
              icon: Icons.star,
              keyboardType: TextInputType.number,
              isRequired: true,
            ),

            const SizedBox(height: 20),
            const SectionTitle(title: "Price & Media"),

            ReusableTextField(
              controller: controller.priceC,
              label: "Price (Rp)",
              icon: Icons.attach_money,
              keyboardType: TextInputType.number,
              isRequired: true,
            ),
            const SizedBox(height: 12),
            ReusableTextField(
              controller: controller.imageC,
              label: "Image URL",
              icon: Icons.link,
              isRequired: true,
            ),

            const SizedBox(height: 20),
            const SectionTitle(title: "Description"),

            ReusableTextField(
              controller: controller.descC,
              label: "Description",
              icon: Icons.description,
              lines: 4,
              isRequired: true,
            ),

            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: controller.submit,
              icon: const Icon(Icons.save),
              label: const Text("SAVE FILM"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue.shade600,
                minimumSize: const Size.fromHeight(50),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 10),
            OutlinedButton.icon(
              onPressed: Get.back,
              icon: const Icon(Icons.close),
              label: const Text("CANCEL"),
            ),
          ],
        ),
      ),
    );
  }
}
