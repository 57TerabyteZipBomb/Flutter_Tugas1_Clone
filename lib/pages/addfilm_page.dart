import 'package:flutter/material.dart';
import 'package:flutter_project_1/controller/addfilm_controller.dart';
import 'package:get/get.dart';

class AddFilmPage extends StatelessWidget {
  AddFilmPage({super.key});

  final controller = Get.find<AddFilmController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text(controller.film == null ? "Add Film" : "Edit Film"),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: ListView(
            children: [
              TextField(controller: controller.nameC, decoration: const InputDecoration(labelText: "Name")),
              TextField(controller: controller.yearC, decoration: const InputDecoration(labelText: "Year")),
              TextField(controller: controller.lengthC, decoration: const InputDecoration(labelText: "Length")),
              TextField(controller: controller.ratingC, decoration: const InputDecoration(labelText: "Rating")),
              TextField(controller: controller.imageC, decoration: const InputDecoration(labelText: "Image URL")),
              TextField(controller: controller.descC, decoration: const InputDecoration(labelText: "Description"), maxLines: 3),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: controller.submit,
                child: Text(controller.film == null ? "Add" : "Update"),
              )
            ],
          ),
        ),
      );
  }
}