import 'package:flutter/material.dart';
import '../../models/resto_model.dart';
import '../../widgets/custom_card.dart';
import 'content_detail_view.dart';

class ContentListView extends StatelessWidget {
  final Future<List<RestoModel>> futureData;

  const ContentListView({super.key, required this.futureData});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<RestoModel>>(
      future: futureData,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator());
        if (snapshot.hasError) return Center(child: Text("Error: ${snapshot.error}"));
        if (!snapshot.hasData || snapshot.data!.isEmpty) return const Center(child: Text("Tidak ada data"));

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: snapshot.data!.length,
          itemBuilder: (context, index) {
            final item = snapshot.data![index];
            return CustomCard(
              name: item.name,
              city: item.city,
              rating: item.rating.toString(),
              imageUrl: item.imageUrl,
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (c) => ContentDetailView(id: item.id)));
              },
            );
          },
        );
      },
    );
  }
}