import 'package:flutter/material.dart';
import '../widgets/bottom_nav.dart';

class RecipeDetailPage extends StatelessWidget {
  const RecipeDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3EFB6),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [

              const SizedBox(height: 10),

              // OPTIONAL: BACK BUTTON
              Align(
                alignment: Alignment.centerLeft,
                child: IconButton(
                  icon: const Icon(Icons.arrow_back, size: 28, color: Colors.black),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
              ),

              const SizedBox(height: 10),

              // ----- TITLE -----
              const Text(
                "SAVOUR IT!",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 25),

              // ----- CIRCLE IMAGE -----
              Center(
                child: Container(
                  width: 190,
                  height: 190,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: const Color(0xFFB6651A),
                      width: 5,
                    ),
                    image: const DecorationImage(
                      image: AssetImage("assets/Rendang.jpg"),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 25),

              // ----- FOOD NAME -----
              const Text(
                "Rendang Daging Sapi",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 5),

              // ----- SUBTITLE -----
              const Text(
                "Bahan - bahan",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 10),

              // ----- INGREDIENT CARD -----
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: const Color(0xFFB6651A),
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    IngredientItem("500 gram daging sapi, potong dadu"),
                    IngredientItem("200 ml santan kental"),
                    IngredientItem("3 lembar daun jeruk"),
                    IngredientItem("2 batang serai, memarkan"),
                    IngredientItem("1 sdt garam"),
                    IngredientItem("1/2 sdt merica bubuk"),
                    IngredientItem("Minyak untuk menumis"),
                    IngredientItem("Air secukupnya"),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // ----- INSTRUCTION TITLE -----
              const Text(
                "Langkah - langkah",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: const Color(0xFFB6651A),
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    IngredientItem("500 gram daging sapi, potong dadu"),
                    IngredientItem("200 ml santan kental"),
                    IngredientItem("3 lembar daun jeruk"),
                    IngredientItem("2 batang serai, memarkan"),
                    IngredientItem("1 sdt garam"),
                    IngredientItem("1/2 sdt merica bubuk"),
                    IngredientItem("Minyak untuk menumis"),
                    IngredientItem("Air secukupnya"),
                  ],
                ),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),

      // ----- BOTTOM NAV -----
      bottomNavigationBar: BottomNav(
        currentIndex: 1,
        onTap: (index) {
          if (index == 0) {
            Navigator.pushNamed(context, '/categories');
          } else if (index == 1) {
            Navigator.pushNamed(context, '/');
          } else if (index == 2) {
            Navigator.pushNamed(context, '/settings');
          }
        },
      ),
    );
  }
}


// ===== WIDGET UNTUK LIST BAHAN =====
class IngredientItem extends StatelessWidget {
  final String text;

  const IngredientItem(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Text(
        "• $text",
        style: const TextStyle(
          fontSize: 16,
          color: Colors.white,
        ),
      ),
    );
  }
}