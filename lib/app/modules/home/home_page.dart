import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/recipe_data.dart';
import '../../widgets/recipe_card.dart';
import '../../routes/app_pages.dart';

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Resep Makanan Tradisional',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.deepOrange,
        elevation: 2,
      ),
      drawer: _buildDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 8.0),
              child: Text(
                'Jelajahi Resep Nusantara',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.only(bottom: 12.0),
              child: Text(
                'Kumpulan resep masakan tradisional Indonesia yang lezat dan mudah dibuat',
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
            ),
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.75,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemCount: RecipeData.recipes.length,
                itemBuilder: (context, index) {
                  return RecipeCard(recipe: RecipeData.recipes[index]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawer() {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.deepOrange, Colors.orangeAccent],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: const Icon(
                    Icons.restaurant_menu,
                    size: 40,
                    color: Colors.deepOrange,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Resep Nusantara',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Text(
                  'by Chef Renggo Pandora',
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home, color: Colors.deepOrange),
            title: const Text('Beranda'),
            onTap: () {
              Get.back();
              Get.toNamed(Routes.HOME);
            },
          ),
          ListTile(
            leading: const Icon(Icons.lightbulb, color: Colors.deepOrange),
            title: const Text('Tips Memasak'),
            onTap: () {
              Get.back();
              Get.toNamed(Routes.TIPS);
            },
          ),
          ListTile(
            leading: const Icon(Icons.person, color: Colors.deepOrange),
            title: const Text('Tentang Chef'),
            onTap: () {
              Get.back();
              Get.toNamed(Routes.ABOUT);
            },
          ),
          ListTile(
            leading: const Icon(Icons.contact_mail, color: Colors.deepOrange),
            title: const Text('Kontak Chef'),
            onTap: () {
              Get.back();
              Get.toNamed(Routes.CONTACT);
            },
          ),
          const Divider(),
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              'Versi 1.0.0',
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }
}
