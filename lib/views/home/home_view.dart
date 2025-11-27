import 'package:flutter/material.dart';
import '../../controllers/auth_controller.dart';
import '../../controllers/data_controller.dart';
import '../../models/resto_model.dart';
import '../content/content_list_view.dart';
import '../content/favorite_list_view.dart';
import '../auth/login_view.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});
  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final DataController _dataController = DataController();
  final AuthController _authController = AuthController();
  
  String username = "";
  String selectedCategory = "Semua";
  final List<String> categories = ["Semua", "Italia", "Modern", "Sunda", "Jawa", "Bali"];
  
  late Future<List<RestoModel>> _futureData;

  @override
  void initState() {
    super.initState();
    _loadUser();
    _fetchData();
  }

  void _loadUser() async {
    String u = await _authController.getCurrentUser();
    setState(() => username = u);
  }

  void _fetchData() {
    setState(() {
      _futureData = _dataController.getRestaurants(selectedCategory);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Halo, $username!", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (c) => const FavoriteListView())),
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await _authController.logout();
              if(mounted) Navigator.pushReplacement(context, MaterialPageRoute(builder: (c) => const LoginView()));
            },
          ),
        ],
      ),
      body: Column(
        children: [
          SizedBox(
            height: 60,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.all(8),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final cat = categories[index];
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text(cat),
                    selected: selectedCategory == cat,
                    onSelected: (val) {
                      setState(() => selectedCategory = cat);
                      _fetchData();
                    },
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: ContentListView(futureData: _futureData),
          ),
        ],
      ),
    );
  }
}