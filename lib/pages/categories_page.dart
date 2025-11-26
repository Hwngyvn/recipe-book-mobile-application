import 'package:flutter/material.dart';
import '../widgets/bottom_nav.dart';
import '../widgets/horizontal_recipe_card.dart';

class CategoriesPage extends StatefulWidget {
  const CategoriesPage({super.key});

  @override
  State<CategoriesPage> createState() => _CategoriesPageState();
}

class _CategoriesPageState extends State<CategoriesPage> {
  bool showMoreCategories = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3EFB6),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              const SizedBox(height: 10),

              const Text(
                "KATEGORI",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),
              const Text(
                "Makanan",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),

              const SizedBox(height: 15),

              // ------------ ROW 1 -------------
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _categoryItem(icon: Icons.set_meal, label: "Ayam"),
                  _categoryItem(icon: Icons.eco, label: "Salad"),
                  _categoryItem(icon: Icons.soup_kitchen, label: "Sup"),
                  _categoryItem(icon: Icons.cake, label: "Dessert"),
                ],
              ),

              const SizedBox(height: 15),

              // ------------ ROW 2 (ANIMATED SLIDE + FADE) -------------
              if (showMoreCategories) ...[
                const Text(
                  "Minuman",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),

                const SizedBox(height: 10),
              ],

              AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                switchInCurve: Curves.easeOut,
                switchOutCurve: Curves.easeIn,
                transitionBuilder: (child, animation) {
                  final slideAnimation = Tween<Offset>(
                    begin: const Offset(0, -0.2), // sedikit naik
                    end: Offset.zero,
                  ).animate(animation);

                  return FadeTransition(
                    opacity: animation,
                    child: SlideTransition(
                      position: slideAnimation,
                      child: child,
                    ),
                  );
                },

                
                child: showMoreCategories
                    ? Row(
                        key: const ValueKey(1),
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _categoryItem(icon: Icons.local_drink, label: "Jus"),
                          _categoryItem(icon: Icons.ac_unit, label: "Minuman Dingin"),
                          _categoryItem(icon: Icons.local_cafe, label: "Tradisional"),
                          _categoryItem(icon: Icons.coffee, label: "Kopi"),
                        ],
                      )
                    : const SizedBox(
                        key: ValueKey(2),
                      ),
              ),

              // ------------ ARROW BUTTON (UNDER ROW 1) -------------
              Center(
                child: IconButton(
                  icon: Icon(
                    showMoreCategories ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                    size: 35,
                    color: Colors.orange,
                  ),
                  onPressed: () {
                    setState(() {
                      showMoreCategories = !showMoreCategories;
                    });
                  },
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                "Rekomendasi",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),

              const SizedBox(height: 15),

              // ----- HORIZONTAL RECIPE CARDS -----
              HorizontalRecipeCard(
                title: "Nasi Goreng",
                subtitle: "Nasi goreng spesial dengan bumbu rahasia keluarga",
                imagePath: "assets/food2.jpg",
                onTap: () {
                  Navigator.pushNamed(context, '/detail');
                },
              ),

              const SizedBox(height: 15),

              HorizontalRecipeCard(
                title: "Mie Ayam",
                subtitle: "Sajian mie ayam dengan potongan daging ayam segar",
                imagePath: "assets/Mie_Ayam.jpg",
                onTap: () {
                  Navigator.pushNamed(context, '/detail');
                },
              ),
              
              const SizedBox(height: 15),
              HorizontalRecipeCard(
                title: "Es Teh Manis",
                subtitle: "Minuman segar es teh manis dengan potongan lemon",
                imagePath: "assets/Es_Teh.jpg",
                onTap: () {
                  Navigator.pushNamed(context, '/detail');
                },
              ),

              const SizedBox(height: 15),
              HorizontalRecipeCard(
                title: "Rendang Daging",
                subtitle: "Rendang daging sapi empuk dengan bumbu rempah khas Padang",
                imagePath: "assets/Rendang.jpg",
                onTap: () {
                  Navigator.pushNamed(context, '/detail');
                },
              ),

              const SizedBox(height: 15),
              HorizontalRecipeCard(
                title: "Steak Daging",
                subtitle: "Steak daging sapi pilihan dengan saus lada hitam",
                imagePath: "assets/Steak.jpg",
                onTap: () {
                  Navigator.pushNamed(context, '/detail');
                },
              ),

              const SizedBox(height: 15),
              HorizontalRecipeCard(
                title: "Green Tea",
                subtitle: "Minuman teh hijau segar dengan aroma menenangkan",
                imagePath: "assets/Green_Tea.jpg",
                onTap: () {
                  Navigator.pushNamed(context, '/detail');
                },
              ),
              const SizedBox(height: 15),
              HorizontalRecipeCard(
                title: "Es Mango",
                subtitle: "Minuman es mangga segar dengan potongan buah asli",
                imagePath: "assets/Es_Mango.jpg",
                onTap: () {
                  Navigator.pushNamed(context, '/detail');
                },
              ),
            ],
          ),
        ),
      ),

      bottomNavigationBar: BottomNav(
        currentIndex: 0,
        onTap: (index) {
          if (index == 1) Navigator.pushNamed(context, '/');
          if (index == 2) Navigator.pushNamed(context, '/settings');
        },
      ),
    );
  }

  Widget _categoryItem({required IconData icon, required String label}) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: const BoxDecoration(
            color: Color(0xFFB6651A),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: Colors.white, size: 38),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
      ],
    );
  }
}