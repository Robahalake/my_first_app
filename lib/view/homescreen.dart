import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _categoryIndex = 0;

  final List<Map<String, dynamic>> gadgets = [
    {
      'name': 'Neural Link HW',
      'price': 'KSh 45,000',
      'category': 'Hardware',
      'image':
          'https://images.unsplash.com/photo-1550745165-9bc0b252726f?w=300',
    },
    {
      'name': 'Cyber Deck v2',
      'price': 'KSh 89,000',
      'category': 'Hardware',
      'image':
          'https://images.unsplash.com/photo-1518770660439-4636190af475?w=300',
    },
    {
      'name': 'Neon Visor',
      'price': 'KSh 12,000',
      'category': 'Wearables',
      'image':
          'https://images.unsplash.com/photo-1614850523296-d8c1af93d400?w=300',
    },
    {
      'name': 'Data Glider',
      'price': 'KSh 5,500',
      'category': 'Hardware',
      'image':
          'https://images.unsplash.com/photo-1542393545-10f5cde2c810?w=300',
    },
    {
      'name': 'LED Sneakers',
      'price': 'KSh 15,000',
      'category': 'Wearables',
      'image':
          'https://images.unsplash.com/photo-1562183241-b937e95585b6?w=300',
    },
    {
      'name': 'EMP Grenade',
      'price': 'KSh 2,500',
      'category': 'Defense',
      'image':
          'https://images.unsplash.com/photo-1584036561566-baf2418309a0?w=300',
    },
  ];

  final List<String> cats = ['All', 'Hardware', 'Wearables', 'Defense'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0C29),
      appBar: AppBar(
        title: const Text(
          "CYBER-VAULT 2077",
          style: TextStyle(letterSpacing: 2, fontWeight: FontWeight.w900),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 100,
              width: double.infinity,
              margin: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Colors.cyan, Colors.purpleAccent],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Center(
                child: Text(
                  "UPGRADE YOUR RIG",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 50,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: cats.length,
                itemBuilder: (context, index) => Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: ChoiceChip(
                    label: Text(
                      cats[index],
                      style: TextStyle(
                        color: _categoryIndex == index
                            ? Colors.black
                            : Colors.cyan,
                      ),
                    ),
                    selected: _categoryIndex == index,
                    selectedColor: Colors.cyanAccent,
                    backgroundColor: Colors.black45,
                    onSelected: (val) => setState(() => _categoryIndex = index),
                  ),
                ),
              ),
            ),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.all(15),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.75,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
              ),
              itemCount: gadgets
                  .where(
                    (g) =>
                        _categoryIndex == 0 ||
                        g['category'] == cats[_categoryIndex],
                  )
                  .length,
              itemBuilder: (context, index) {
                var item = gadgets
                    .where(
                      (g) =>
                          _categoryIndex == 0 ||
                          g['category'] == cats[_categoryIndex],
                    )
                    .toList()[index];

                // ADDED GESTURE DETECTOR HERE
                return GestureDetector(
                  onTap: () {
                    Get.toNamed("/gadgets", arguments: item);
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFF302B63),
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(
                        color: Colors.cyanAccent.withAlpha(77),
                      ), // FIXED deprecated warning
                    ),
                    child: Column(
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(15),
                            child: Image.network(
                              item['image'],
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            item['name'],
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        Text(
                          item['price'],
                          style: const TextStyle(color: Colors.cyanAccent),
                        ),
                        const SizedBox(height: 10),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
      bottomNavigationBar: CurvedNavigationBar(
        backgroundColor: const Color(0xFF0F0C29),
        color: Colors.cyanAccent,
        buttonBackgroundColor: Colors.purpleAccent,
        items: const [
          Icon(Icons.bolt, size: 30),
          Icon(Icons.search, size: 30),
          Icon(Icons.inventory_2, size: 30),
          Icon(Icons.settings, size: 30),
        ],
        onTap: (index) {},
      ),
    );
  }
}
