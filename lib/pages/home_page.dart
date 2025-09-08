import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../providers/cart_provider.dart';
import '../providers/wishlist_provider.dart';
import '../widgets/product_card.dart';
import 'product_detail_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  List<Product> get _products => const [
        Product(
          id: 'p1',
          title: 'Puma speedcat red',
          price: 1500000,
          image: 'assets/shoes.png',
          category: 'Fashion',
          description:
              'The Puma Speedcat is a running shoe that combines style and performance for a sporty and stylish look.',
        ),
        Product(
          id: 'p2',
          title: 'Apple Watch',
          price: 10000000,
          image: 'assets/watch.png',
          category: 'Electronics',
          description:
              'A sleek and stylish smartwatch from Apple, perfect for everyday use and fitness tracking.',
        ),
        Product(
          id: 'p3',
          title: 'Gaming chair',
          price: 7000000,
          image: 'assets/chair.png',
          category: 'Furniture',
          description:
              'A comfortable and ergonomic gaming chair with adjustable height and lumbar support, perfect for long gaming sessions.',
        ),
        Product(
          id: 'p4',
          title: 'Iphone 13',
          price: 20000000,
          image: 'assets/phone.png',
          category: 'Electronics',
          description:
              'A cutting-edge smartphone from Apple, featuring a stunning display, advanced camera system, and long-lasting battery life.',
        ),
        Product(
          id: 'p5',
          title: 'Turbo Shirt',
          price: 2000000,
          image: 'assets/tshirt.png',
          category: 'Fashion',
          description:
              'A comfortable and stylish shirt with a sleek design, perfect for everyday wear and casual outings.',
        ),
        Product(
          id: 'p6',
          title: 'HP Pavilion 15',
          price: 1500000000,
          image: 'assets/laptop.png',
          category: 'laptops',
          description:
              'A powerful and sleek laptop from HP, featuring a stunning display, powerful processor, and long-lasting battery life.',
        ),
      ];

  @override
  Widget build(BuildContext context) {
    final cart = context.read<CartProvider>();
    for (final p in _products) {
      cart.register(p);
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none),
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            promoBanner(context),
            const SizedBox(height: 16),
            const Text('Popular Categories',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            SizedBox(
              height: 78,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: const [
                  _Cat(icon: Icons.phone_iphone, label: 'Phones'),
                  _Cat(icon: Icons.computer, label: 'Laptops'),
                  _Cat(icon: Icons.watch, label: 'Watches'),
                  _Cat(icon: Icons.chair, label: 'Furniture'),
                  _Cat(icon: Icons.shopping_bag, label: 'Fashion'),
                  _Cat(icon: Icons.checkroom, label: 'T-Shirts'),
                ],
              ),
            ),
            const SizedBox(height: 16),
            const Text('Recommended Products',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            GridView.builder(
              itemCount: _products.length,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 8,
                  childAspectRatio: .72),
              itemBuilder: (c, i) {
                final p = _products[i];
                final fav = c.watch<WishlistProvider>().isFav(p);
                return ProductCard(
                  product: p,
                  isFavorite: fav,
                  onFavToggle: () => c.read<WishlistProvider>().toggle(p),
                  onAddToCart: () => c.read<CartProvider>().add(p),
                  onOpen: () => Navigator.push(
                      c,
                      MaterialPageRoute(
                          builder: (_) => ProductDetailPage(product: p))),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget promoBanner(BuildContext context) {
    return Container(
      height: 140,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: LinearGradient(
            colors: [Colors.lightBlue.shade200, Colors.blue.shade400]),
      ),
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Flash Sale 30% OFF',
                    style:
                        TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                SizedBox(height: 6),
                Text('Ends in 04:32:11')
              ],
            ),
          ),
          FilledButton(
            onPressed: () {},
            child: const Text('Buy Now'),
          )
        ],
      ),
    );
  }
}

class _Cat extends StatelessWidget {
  final IconData icon;
  final String label;
  const _Cat({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: Column(
        children: [
          CircleAvatar(
              radius: 26,
              backgroundColor: Colors.blueGrey.shade100,
              child: Icon(icon, color: Colors.blueAccent)),
          const SizedBox(height: 6),
          Text(label, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}
