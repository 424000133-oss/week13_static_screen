import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

const Color primaryGreen = Color(0xFF147D4A);
const Color lightGreen = Color(0xFFE5F5EC);
const Color backgroundColor = Color(0xFFF8FAF8);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Axiom Foodmart',
      theme: ThemeData(
        scaffoldBackgroundColor: backgroundColor,
        colorScheme: ColorScheme.fromSeed(seedColor: primaryGreen),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Row(
          children: [
            Icon(Icons.shopping_basket, color: primaryGreen),
            SizedBox(width: 8),
            Text(
              'AxiomFood Mart - Week 13',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ],
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.person_outline, color: primaryGreen),
          ),
        ],
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Search Bar
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.search, color: Colors.grey),
                          SizedBox(width: 10),
                          Text(
                            'Search products',
                            style: TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 22),

                    // Categories Header
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Categories',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'See all',
                          style: TextStyle(color: primaryGreen, fontSize: 12),
                        ),
                      ],
                    ),

                    const SizedBox(height: 15),

                    // Categories
                    const Row(
                      children: [
                        Expanded(
                          child: CategoryItem(
                            icon: Icons.eco,
                            name: 'Fruits',
                            color: Color(0xFFEDE3FF),
                          ),
                        ),
                        Expanded(
                          child: CategoryItem(
                            icon: Icons.grass,
                            name: 'Vegetables',
                            color: Color(0xFFE6F4EC),
                          ),
                        ),
                        Expanded(
                          child: CategoryItem(
                            icon: Icons.restaurant,
                            name: 'Meat',
                            color: Color(0xFFFCE8E8),
                          ),
                        ),
                        Expanded(
                          child: CategoryItem(
                            icon: Icons.local_drink,
                            name: 'Dairy',
                            color: Color(0xFFE8F1FC),
                          ),
                        ),
                        Expanded(
                          child: CategoryItem(
                            icon: Icons.bakery_dining,
                            name: 'Bakery',
                            color: Color(0xFFFFF2DB),
                          ),
                        ),
                        Expanded(
                          child: CategoryItem(
                            icon: Icons.local_cafe,
                            name: 'Drinks',
                            color: Color(0xFFE5F5EC),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 25),

                    // Featured Products Header
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Featured Products',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'See all',
                          style: TextStyle(color: primaryGreen, fontSize: 12),
                        ),
                      ],
                    ),

                    const SizedBox(height: 15),

                    // Product Grid
                    GridView.count(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      childAspectRatio: 0.9,
                      children: const [
                        ProductCard(
                          name: 'Fresh Apples',
                          price: '₱120 / kg',
                          emoji: '🍎',
                        ),
                        ProductCard(
                          name: 'Fresh Milk',
                          price: '₱95',
                          emoji: '🥛',
                        ),
                        ProductCard(
                          name: 'Fresh Bread',
                          price: '₱45',
                          emoji: '🍞',
                        ),
                        ProductCard(
                          name: 'Fresh Vegetables',
                          price: '₱150',
                          emoji: '🥬',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),

      // Bottom Navigation
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: primaryGreen,
        unselectedItemColor: Colors.grey,
        currentIndex: 0,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'Cart',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

// Category Widget
class CategoryItem extends StatelessWidget {
  final IconData icon;
  final String name;
  final Color color;

  const CategoryItem({
    super.key,
    required this.icon,
    required this.name,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          child: Icon(icon, color: primaryGreen, size: 20),
        ),
        const SizedBox(height: 6),
        Text(
          name,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontSize: 9),
        ),
      ],
    );
  }
}

// Product Card Widget
class ProductCard extends StatelessWidget {
  final String name;
  final String price;
  final String emoji;

  const ProductCard({
    super.key,
    required this.name,
    required this.price,
    required this.emoji,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: lightGreen,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Center(
                child: Text(emoji, style: const TextStyle(fontSize: 48)),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            price,
            style: const TextStyle(
              fontSize: 12,
              color: primaryGreen,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 7),
            decoration: BoxDecoration(
              color: lightGreen,
              borderRadius: BorderRadius.circular(7),
            ),
            child: const Center(
              child: Text(
                'View →',
                style: TextStyle(
                  color: primaryGreen,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
