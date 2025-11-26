import 'package:flutter/material.dart';
import '../widgets/bottom_nav.dart';
import '../widgets/recipe_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String searchQuery = "";

  // --- DATA RESEP UNTUK SEARCH ---
  List<Map<String, String>> recipes = [
    {
      "title": "Nasi Padang",
      "subtitle": "Rendang khas Minang pedas gurih",
      "image": "assets/food1.jpg"
    },
    {
      "title": "Nasi Goreng",
      "subtitle": "Nasi goreng sederhana enak",
      "image": "assets/food2.jpg"
    },
    {
      "title": "Kerak Telor",
      "subtitle": "Kerak telor gurih khas Betawi",
      "image": "assets/food3.jpg"
    },
    {
      "title": "Bakso",
      "subtitle": "Bakso Jawa gurih dan lezat",
      "image": "assets/baksojawa.jpg"
    },
    {
      "title": "Green Tea",
      "subtitle": "Minuman teh hijau segar",
      "image": "assets/Green_Tea.jpg"
    },
    {
      "title": "Es Teh",
      "subtitle": "Es teh manis segar",
      "image": "assets/Es_Teh.jpg"
    },
    {
      "title": "Es Mango",
      "subtitle": "Es mangga segar lezat",
      "image": "assets/Es_Mango.jpg"
    },
    {
      "title": "Mie Ayam",
      "subtitle": "Mie ayam gurih",
      "image": "assets/Mie_Ayam.jpg"
    },
    {
      "title": "Steak",
      "subtitle": "Steak sapi empuk",
      "image": "assets/Steak.jpg"
    },
    {
      "title": "Rendang",
      "subtitle": "Rendang sapi pedas",
      "image": "assets/Rendang.jpg"
    },
  ];

  List<Map<String, String>> filteredRecipes = [];

  @override
  void initState() {
    super.initState();
    filteredRecipes = recipes;
  }

  void updateSearch(String query) {
    setState(() {
      searchQuery = query;

      filteredRecipes = recipes.where((recipe) {
        return recipe["title"]!
            .toLowerCase()
            .contains(query.toLowerCase());
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3EFB6),

      // ===== APPBAR UNTUK DRAWER =====
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),

      // ===== DRAWER =====
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(
                color: Color(0xFFB6651A),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Image(
                    image: AssetImage("assets/Logo_Savour_It.png"),
                    width: 80,
                    height: 80,
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Savour It!",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            ListTile(
              leading: const Icon(Icons.home),
              title: const Text("Home"),
              onTap: () {
                Navigator.pop(context);
              },
            ),

            ListTile(
              leading: const Icon(Icons.restaurant_menu),
              title: const Text("Categories"),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/categories');
              },
            ),

            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text("Pengaturan"),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/settings');
              },
            ),
          ],
        ),
      ),

      // ===== BOTTOM NAV =====
      bottomNavigationBar: BottomNav(
        currentIndex: 1,
        onTap: (index) {
          if (index == 0) Navigator.pushNamed(context, '/categories');
          if (index == 2) Navigator.pushNamed(context, '/settings');
        },
      ),

      // ===== BODY =====
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // TITLE
              const SizedBox(height: 10),
              const Text(
                "Savour It!",
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              // ===== SEARCH BAR (BERFUNGSI) =====
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: Colors.orange, width: 2),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.search, color: Colors.orange),
                    const SizedBox(width: 10),

                    Expanded(
                      child: TextField(
                        onChanged: updateSearch,
                        decoration: const InputDecoration(
                          hintText: "Search recipe",
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // ======= HASIL SEARCH =======
              if (searchQuery.isNotEmpty)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Hasil pencarian untuk \"$searchQuery\":",
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Column(
                      children: filteredRecipes.map((recipe) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: SmallRecipeCard(
                            title: recipe["title"]!,
                            subtitle: recipe["subtitle"]!,
                            imagePath: recipe["image"]!,
                            onTap: () {
                              Navigator.pushNamed(context, '/detail');
                            },
                          ),
                        );
                      }).toList(),
                    ),

                    const SizedBox(height: 20),
                  ],
                ),

              // Jika tidak search → tampilkan konten normal
              if (searchQuery.isEmpty) ...[
                const Text(
                  "Resep Hari Ini",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),

                const SizedBox(height: 10),

                // RESEP HARI INI CARD
                InkWell(
                  onTap: () {
                    Navigator.pushNamed(context, '/detail');
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFB6651A),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    padding: const EdgeInsets.all(15),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: const [
                              Text(
                                "Bakso",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 8),
                              Text(
                                "Makanan Jawa yang lezat dan menggugah selera.",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(width: 10),

                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.asset(
                            "assets/baksojawa.jpg",
                            width: 110,
                            height: 100,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                const Text(
                  "Resep Populer",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),

                const SizedBox(height: 15),

                // GRID 1
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SmallRecipeCard(
                      title: "Naspad Padang",
                      subtitle: "Rendang khas Minang pedas gurih",
                      imagePath: "assets/food1.jpg",
                      onTap: () => Navigator.pushNamed(context, "/detail"),
                    ),
                    SmallRecipeCard(
                      title: "Nasgor goreng",
                      subtitle: "Nasi goreng sederhana enak",
                      imagePath: "assets/food2.jpg",
                      onTap: () => Navigator.pushNamed(context, "/detail"),
                    ),
                    SmallRecipeCard(
                      title: "Kerak Telor",
                      subtitle: "Kerak Telor gurih lezat",
                      imagePath: "assets/food3.jpg",
                      onTap: () => Navigator.pushNamed(context, "/detail"),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                const Text(
                  "Jelajahi lebih banyak resep",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),

                const SizedBox(height: 15),

                // GRID 2
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SmallRecipeCard(
                      title: "Green Tea",
                      subtitle: "Minuman teh hijau segar",
                      imagePath: "assets/Green_Tea.jpg",
                      onTap: () => Navigator.pushNamed(context, "/detail"),
                    ),
                    SmallRecipeCard(
                      title: "Es Teh",
                      subtitle: "Es teh manis segar",
                      imagePath: "assets/Es_Teh.jpg",
                      onTap: () => Navigator.pushNamed(context, "/detail"),
                    ),
                    SmallRecipeCard(
                      title: "Es Mango",
                      subtitle: "Es mangga segar lezat",
                      imagePath: "assets/Es_Mango.jpg",
                      onTap: () => Navigator.pushNamed(context, "/detail"),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // GRID 3
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SmallRecipeCard(
                      title: "Mie Ayam",
                      subtitle: "Mie ayam gurih",
                      imagePath: "assets/Mie_Ayam.jpg",
                      onTap: () => Navigator.pushNamed(context, "/detail"),
                    ),
                    SmallRecipeCard(
                      title: "Steak",
                      subtitle: "Steak sapi empuk",
                      imagePath: "assets/Steak.jpg",
                      onTap: () => Navigator.pushNamed(context, "/detail"),
                    ),
                    SmallRecipeCard(
                      title: "Rendang",
                      subtitle: "Rendang sapi pedas",
                      imagePath: "assets/Rendang.jpg",
                      onTap: () => Navigator.pushNamed(context, "/detail"),
                    ),
                  ],
                ),

                const SizedBox(height: 20),
              ],
            ],
          ),
        ),
      ),
    );
  }
}