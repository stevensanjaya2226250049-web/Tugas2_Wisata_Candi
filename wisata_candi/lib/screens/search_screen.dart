import 'package:flutter/material.dart';
import 'package:wisata_candi/data/candi_data.dart';
import 'package:wisata_candi/models/candi.dart';
import 'package:wisata_candi/widgets/candi_list_tile.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String _query = '';

  List<Candi> get _filteredCandi => candiList
      .where((candi) =>
          candi.name.toLowerCase().contains(_query.toLowerCase()) ||
          candi.location.toLowerCase().contains(_query.toLowerCase()))
      .toList();

  @override
  Widget build(BuildContext context) {
    final results = _filteredCandi;

    return Scaffold(
      appBar: AppBar(title: const Text('Pencarian Candi')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              onChanged: (value) => setState(() => _query = value),
              decoration: InputDecoration(
                hintText: 'Cari nama atau lokasi candi...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.deepPurple[50],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          Expanded(
            child: results.isEmpty
                ? const Center(child: Text('Candi tidak ditemukan'))
                : ListView.builder(
                    itemCount: results.length,
                    itemBuilder: (context, index) => CandiListTile(
                      candi: results[index],
                      onReturn: () => setState(() {}),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
