import 'package:flutter/material.dart';

// Dummy cart & wishlist global
List<Map<String, dynamic>> cart = [];
List<Map<String, dynamic>> wishlist = [];

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final List<Map<String, dynamic>> _products = [
    {
      "name": "Sepatu speed cat",
      "price": 1500000,
      "image": "assets/shoes.png",
      "desc": "Fast and stylish shoes for any occasion."
    },
    {
      "name": "Turbo shirt",
      "price": 2000000,
      "image": "assets/tshirt.png",
      "desc": "Comfortable and stylish shirt for any occasion."
    },
    {
      "name": "Iphone 13",
      "price": 20000000,
      "image": "assets/phone.png",
      "desc": "Powerful and stylish phone for any occasion."
    },
    {
      "name": "Apple Watch",
      "price": 10000000,
      "image": "assets/watch.png",
      "desc": "Smart and stylish watch for any occasion."
    },
    {
      "name": "Laptop HP",
      "price": 1500000000,
      "image": "assets/laptop.png",
      "desc": "Powerful and stylish laptop for any occasion."
    },
    {
      "name": "Gaming Chair",
      "price": 7000000,
      "image": "assets/chair.png",
      "desc": "Comfortable and stylish gaming chair for any occasion."
    },
  ];

  String query = "";

  @override
  Widget build(BuildContext context) {
    final results = _products
        .where((p) => p["name"].toLowerCase().contains(query.toLowerCase()))
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Search Products')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                hintText: 'Search products...',
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onChanged: (value) {
                setState(() {
                  query = value;
                });
              },
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: results.isEmpty && query.isNotEmpty
                  ? 0
                  : (query.isEmpty ? _products.length : results.length),
              itemBuilder: (context, index) {
                final product =
                    query.isEmpty ? _products[index] : results[index];

                return Card(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: ListTile(
                    leading: Image.asset(product["image"], width: 50),
                    title: Text(product["name"]),
                    subtitle: Text("Rp ${product["price"]}"),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ProductDetailPage(product: product),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class ProductDetailPage extends StatelessWidget {
  final Map<String, dynamic> product;
  const ProductDetailPage({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    bool isFav = wishlist.contains(product);

    return Scaffold(
      appBar: AppBar(title: Text(product["name"])),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Image.asset(product["image"], height: 200),
            const SizedBox(height: 20),
            Text(product["name"],
                style:
                    const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text("Rp ${product["price"]}",
                style: const TextStyle(fontSize: 18, color: Colors.green)),
            const SizedBox(height: 15),
            Text(product["desc"] ?? "No description available",
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16, color: Colors.black54)),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      minimumSize: const Size(150, 50)),
                  onPressed: () {
                    if (!cart.contains(product)) {
                      cart.add(product);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                            content: Text("${product["name"]} added to cart!")),
                      );
                    }
                  },
                  icon: const Icon(Icons.shopping_cart),
                  label: const Text("Add to Cart"),
                ),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: isFav ? Colors.blue : Colors.red,
                      minimumSize: const Size(150, 50)),
                  onPressed: () {
                    if (isFav) {
                      wishlist.remove(product);
                    } else {
                      wishlist.add(product);
                    }
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                          content: Text(isFav
                              ? "${product["name"]} removed from favorites!"
                              : "${product["name"]} added to favorites!")),
                    );
                  },
                  icon: const Icon(Icons.favorite),
                  label: const Text("Favorite"),
                ),
              ],
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  minimumSize: const Size(double.infinity, 50)),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => PurchasePage(product: product)),
                );
              },
              child: const Text("Buy Now"),
            )
          ],
        ),
      ),
    );
  }
}

// Dummy PurchasePage
class PurchasePage extends StatelessWidget {
  final Map<String, dynamic> product;
  const PurchasePage({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Purchase ${product["name"]}")),
      body: Center(
        child: Text(
          "Proceed to buy ${product["name"]} for Rp ${product["price"]}",
          style: const TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
