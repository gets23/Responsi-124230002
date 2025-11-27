import 'package:flutter/material.dart';
import '../../controllers/data_controller.dart';
import '../../controllers/favorite_controller.dart';
import '../../models/resto_model.dart';

class ContentDetailView extends StatefulWidget {
  final String id;
  const ContentDetailView({super.key, required this.id});
  @override
  State<ContentDetailView> createState() => _ContentDetailViewState();
}

class _ContentDetailViewState extends State<ContentDetailView> {
  final DataController _dataController = DataController();
  final FavoriteController _favController = FavoriteController();
  
  late Future<RestoModel> _futureDetail;
  bool isFavorite = false;

  @override
  void initState() {
    super.initState();
    _futureDetail = _dataController.getDetail(widget.id);
    isFavorite = _favController.isFavorite(widget.id);
  }

  void _toggleFav(RestoModel item) {
    setState(() {
      bool saved = _favController.toggleFavorite(widget.id, item.toMap());
      isFavorite = saved;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(saved ? "Disimpan ke Favorit" : "Dihapus dari Favorit"),
        backgroundColor: saved ? Colors.green : Colors.red,
      ));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Detail Resto")),
      body: FutureBuilder<RestoModel>(
        future: _futureDetail,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator());
          if (snapshot.hasError) return Center(child: Text("Error: ${snapshot.error}"));
          
          final item = snapshot.data!;
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    Image.network(item.imageUrl, width: double.infinity, height: 250, fit: BoxFit.cover),
                    Positioned(
                      top: 10, right: 10,
                      child: CircleAvatar(
                        backgroundColor: Colors.white,
                        child: IconButton(
                          icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border, color: isFavorite ? Colors.red : Colors.grey),
                          onPressed: () => _toggleFav(item),
                        ),
                      ),
                    )
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item.name, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      Text("${item.city}, ${item.address ?? ''}"),
                      const SizedBox(height: 16),
                      Wrap(spacing: 8, children: item.categories.map((e) => Chip(label: Text(e))).toList()),
                      const SizedBox(height: 16),
                      const Text("Deskripsi:", style: TextStyle(fontWeight: FontWeight.bold)),
                      Text(item.description, textAlign: TextAlign.justify),
                      const SizedBox(height: 16),
                    ],
                  ),
                )
              ],
            ),
          );
        },
      ),
    );
  }
}