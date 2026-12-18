import 'package:flutter/material.dart';
import 'package:wisata_candi/data/candi_data.dart';
import 'package:wisata_candi/widgets/candi_list_tile.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  @override
  Widget build(BuildContext context) {
    final favorites = candiList.where((candi) => candi.isFavorite).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Candi Favorit')),
      body: favorites.isEmpty
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.favorite_border,
                    size: 64,
                    color: Colors.deepPurple[200],
                  ),
                  const SizedBox(height: 12),
                  const Text('Belum ada candi favorit'),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: favorites.length,
              itemBuilder: (context, index) => CandiListTile(
                candi: favorites[index],
                onReturn: () => setState(() {}),
              ),
            ),
    );
  }
}
