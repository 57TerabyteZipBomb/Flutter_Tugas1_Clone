import 'package:flutter/material.dart';
import 'package:flutter_project_1/controller/addfilm_controller.dart';
import 'package:get/get.dart';

class AddFilmPage extends StatelessWidget {
  AddFilmPage({super.key});

  final controller = Get.find<AddFilmController>();

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isWide = width > 800;

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: Text(controller.film == null ? "Add Film" : "Edit Film"),
        centerTitle: true,
        backgroundColor: Colors.blue.shade600,
        elevation: 2,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: Container(
            constraints: BoxConstraints(maxWidth: isWide ? 900 : 500),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                )
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildField(controller.nameC, "Film Name", Icons.movie),
                _buildField(controller.yearC, "Year", Icons.calendar_today,
                    keyboard: TextInputType.number),
                isWide
                    ? Row(
                        children: [
                          Expanded(
                            child: _buildField(
                              controller.ratingC,
                              "Rating",
                              Icons.star,
                              keyboard: TextInputType.number,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _buildField(
                              controller.priceC,
                              "Price",
                              Icons.attach_money,
                              keyboard: TextInputType.number,
                            ),
                          ),
                        ],
                      )
                    : Column(
                        children: [
                          _buildField(
                            controller.ratingC,
                            "Rating",
                            Icons.star,
                            keyboard: TextInputType.number,
                          ),
                          _buildField(
                            controller.priceC,
                            "Price",
                            Icons.attach_money,
                            keyboard: TextInputType.number,
                          ),
                        ],
                      ),

                _buildField(controller.imageC, "Image URL", Icons.link),
                _buildField(controller.descC, "Description", Icons.description,
                    lines: 4),

                const SizedBox(height: 24),

                SizedBox(
                  height: 48,
                  child: ElevatedButton.icon(
                    onPressed: controller.submit,
                    icon: const Icon(Icons.save),
                    label: const Text("SAVE FILM"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue.shade600,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildField(
    TextEditingController controller,
    String label,
    IconData icon, {
    int lines = 1,
    TextInputType keyboard = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextField(
        controller: controller,
        maxLines: lines,
        keyboardType: keyboard,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: Colors.blue),
          filled: true,
          fillColor: Colors.blue.shade50,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: Colors.blue.shade600),
          ),
        ),
      ),
    );
  }
}
