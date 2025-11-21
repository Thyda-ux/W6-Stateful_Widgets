import 'package:flutter/material.dart';

class FavoriteCard extends StatelessWidget {
  final bool isFavorite;

  const FavoriteCard({
    super.key,
    required this.isFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: const Text("title"),
        subtitle: const Text("description"),
        trailing: Icon(
          isFavorite ? Icons.favorite : Icons.favorite_border,
          color: isFavorite ? Colors.red : Colors.grey,
        ),
      ),
    );
  }
}
