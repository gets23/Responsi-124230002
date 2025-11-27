import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../services/hive_service.dart';
import '../../widgets/custom_card.dart';
import 'content_detail_view.dart';

class FavoriteListView extends StatelessWidget {
  const FavoriteListView({super.key});

  @override
  Widget build(BuildContext context) {
    final Box favBox = Hive.box('favoriteBox'); // Panggil langsung boxnya buat listener

    return Scaffold(
      appBar: AppBar(title: const Text("Restoran Favorit")),
      body: ValueListenableBuilder(
        valueListenable: favBox.listenable(),
        builder: (context, Box box, _) {
          if (box.isEmpty) return const Center(child: Text("Belum ada favorit"));
          
          final list = box.values.toList();
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: list.length,
            itemBuilder: (context, index) {
              final item = list[index];
              return CustomCard(
                name: item['name'],
                city: item['city'],
                rating: item['rating'].toString(),
                imageUrl: "https://restaurant-api.dicoding.dev/images/medium/${item['pictureId']}",
                onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (c) => ContentDetailView(id: item['id'])));
                },
              );
            },
          );
        },
      ),
    );
  }
}