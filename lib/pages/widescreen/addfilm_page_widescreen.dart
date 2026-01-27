import 'package:flutter/material.dart';
import 'package:flutter_project_1/controller/addfilm_controller.dart';
import 'package:flutter_project_1/widgets/reusable_textfield.dart';
import 'package:flutter_project_1/widgets/section_title.dart';
import 'package:get/get.dart';

class AddFilmPageWidescreen extends StatelessWidget {
  AddFilmPageWidescreen({super.key});

  final controller = Get.find<AddFilmController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: Text(
          controller.film == null ? "Add Film" : "Edit Film",
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue.shade600,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(32),
        child: Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 1000),
            padding: const EdgeInsets.all(32),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 15)],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SectionTitle(
                  title: "Basic Information",
                  fontSize: 18,
                ),
                Row(
                  children: [
                    Expanded(
                      child: ReusableTextField(
                        controller: controller.nameC,
                        label: "Film Name",
                        icon: Icons.movie,
                        isRequired: true,
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: ReusableTextField(
                        controller: controller.yearC,
                        label: "Release Year",
                        icon: Icons.calendar_today,
                        keyboardType: TextInputType.number,
                        isRequired: true,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 24),
                const SectionTitle(title: "Pricing & Rating", fontSize: 18),

                Row(
                  children: [
                    Expanded(
                      child: ReusableTextField(
                        controller: controller.ratingC,
                        label: "Rating",
                        icon: Icons.star,
                        keyboardType: TextInputType.number,
                        isRequired: true,
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: ReusableTextField(
                        controller: controller.priceC,
                        label: "Price",
                        icon: Icons.attach_money,
                        keyboardType: TextInputType.number,
                        isRequired: true,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 24),
                const SectionTitle(title: "Description", fontSize: 18),

                ReusableTextField(
                  controller: controller.descC,
                  label: "Film Description",
                  icon: Icons.description,
                  lines: 5,
                  isRequired: true,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
