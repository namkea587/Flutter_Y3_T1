import 'package:flutter/material.dart';

enum Product {
  coffee(name: "Coffee", icon: Icons.coffee, price: 3.0),
  cake(name: "Cake", icon: Icons.cake, price: 4.0),
  pizza(name: "Pizza", icon: Icons.local_pizza, price: 8.0),
  icecream(name: "Ice cream", icon: Icons.icecream, price: 2.0),
  burger(name: "Burger", icon: Icons.lunch_dining, price: 6.0),
  juice(name: "Juice", icon: Icons.local_drink, price: 2.5);

  const Product({
    required this.name,
    required this.icon,
    required this.price,
  });

  final String name;
  final IconData icon;
  final double price;
}

class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    required this.product,
    this.isOnSale = false,
  });


  final Product product;
  final bool isOnSale;

  @override
  Widget build(BuildContext context) {
    final price = isOnSale ? product.price / 2 : product.price;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: BorderRadius.circular(25),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 20,
            backgroundColor: Colors.deepPurple.shade100,
            child: Icon(product.icon, color: Colors.deepPurple),
          ),
          const SizedBox(width: 20),
          Text(product.name),
          const Spacer(),
          Text('${price.toStringAsFixed(1)} \$'),
        ],
      ),
    );
  }
}

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blueGrey,
          title: const Text(
            "EX-2 - Stateless Widgets",
            style: TextStyle(color: Colors.white),
          ),
        ),
        body: ListView(
          padding: const EdgeInsets.all(20),
          children: const [
            ProductCard(product: Product.coffee),
            SizedBox(height: 12),
            ProductCard(product: Product.cake),
            SizedBox(height: 12),
            ProductCard(product: Product.pizza, isOnSale: true),
            SizedBox(height: 12),
            ProductCard(product: Product.icecream),
            SizedBox(height: 12),
            ProductCard(product: Product.burger),
            SizedBox(height: 12),
            ProductCard(product: Product.juice),
          ],
        ),
      ),
    ),
  );
}