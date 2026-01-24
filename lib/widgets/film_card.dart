import 'package:flutter/material.dart';
import 'package:flutter_project_1/models/film_model.dart';

class FilmCard extends StatelessWidget {
  final FilmModel film;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const FilmCard({
    super.key,
    required this.film,
    required this.onEdit,
    required this.onDelete,
    required void Function() onBuy,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        children: [
          ListTile(
            leading: Image.network(
              film.imageUrl.isEmpty
                  ? "https://i.imgur.com/wc6KCkk.png"
                  : film.imageUrl,
              width: 50,
              fit: BoxFit.cover,
            ),
            title: Text(film.name),
            subtitle: Text("${film.year} • ${film.length} • ⭐ ${film.rating}"),
            trailing: PopupMenuButton(
              itemBuilder: (_) => [
                const PopupMenuItem(value: "edit", child: Text("Edit")),
                const PopupMenuItem(value: "delete", child: Text("Delete")),
              ],
              onSelected: (value) {
                if (value == "edit") onEdit();
                if (value == "delete") onDelete();
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Text(film.description),
          ),
        ],
      ),
    );
  }
}
