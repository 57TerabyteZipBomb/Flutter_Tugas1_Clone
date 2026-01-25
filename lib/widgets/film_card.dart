import 'package:flutter/material.dart';
import 'package:flutter_project_1/models/film_model.dart';

class FilmCard extends StatelessWidget {
  final FilmModel film;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback onBuy;

  const FilmCard({
    super.key,
    required this.film,
    required this.onEdit,
    required this.onDelete,
    required this.onBuy,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 768;

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 🎬 Gambar Film (Wide)
          AspectRatio(
            aspectRatio: 16 / 9,
            child: Image.network(
              film.imageUrl.isEmpty
                  ? "https://i.imgur.com/wc6KCkk.png"
                  : film.imageUrl,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) =>
                  const Icon(Icons.broken_image, size: 40),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Judul + Menu
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        film.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    PopupMenuButton(
                      onSelected: (value) {
                        if (value == "edit") onEdit();
                        if (value == "delete") onDelete();
                      },
                      itemBuilder: (_) => const [
                        PopupMenuItem(
                            value: "edit", child: Text("Edit")),
                        PopupMenuItem(
                            value: "delete", child: Text("Delete")),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 4),

                Text(
                  "${film.year} • ${film.length} min • ⭐ ${film.rating}",
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                ),

                const SizedBox(height: 8),

                Text(
                  film.description,
                  maxLines: isMobile ? 2 : 3,
                  overflow: TextOverflow.ellipsis,
                  style:
                      TextStyle(fontSize: 13, color: Colors.grey.shade700),
                ),

                const SizedBox(height: 12),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Rp ${film.price}",
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                    ElevatedButton(
                      onPressed: onBuy,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 151, 250, 162),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8)),
                      ),
                      child: const Text("Buy"),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
