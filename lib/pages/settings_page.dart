import 'package:flutter/material.dart';
import '../widgets/bottom_nav.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool notifOn = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE6EEF2), // warna biru muda Figma

      body: SafeArea(
        child: SingleChildScrollView( // <- supaya tidak overflow
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              const SizedBox(height: 10),

              // ----- TITLE -----
              const Text(
                "Pengaturan",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 25),

              // ----- FONT SIZE -----
              _settingItem(
                title: "Ukuran Font",
                value: "15 px",
              ),

              // ----- LANGUAGE -----
              _settingItem(
                title: "Bahasa Aplikasi",
                value: "Indonesia",
              ),

              // ----- THEME -----
              _settingItem(
                title: "Tampilan",
                value: "Mode terang",
              ),

              // ----- NOTIFICATION -----
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Notifikasi",
                    style: TextStyle(
                      color: Color(0xFFB6651A),
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  Switch(
                    value: notifOn,
                    activeThumbColor: Colors.brown,
                    onChanged: (val) {
                      setState(() {
                        notifOn = val;
                      });
                    },
                  )
                ],
              ),

              const Divider(height: 35),

              // ----- ABOUT -----
              const Text(
                "Tentang",
                style: TextStyle(
                  color: Color(0xFFB6651A),
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 5),
              const Text(
                "Bantuan",
                style: TextStyle(
                  fontSize: 14,
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),

      // ----- BOTTOM NAV -----
      bottomNavigationBar: BottomNav(
        currentIndex: 2, // posisi Settings
        onTap: (index) {
          if (index == 1) {
            Navigator.pushNamed(context, '/');
          } else if (index == 0) {
            Navigator.pushNamed(context, '/categories');
          }
        },
      ),
    );
  }

  // COMPONENT: ONE ROW ITEM
  Widget _settingItem({required String title, required String value}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Color(0xFFB6651A),
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          value,
          style: const TextStyle(fontSize: 14),
        ),
        const SizedBox(height: 8),
        const Divider(), // garis abu tipis
        const SizedBox(height: 8),
      ],
    );
  }
}