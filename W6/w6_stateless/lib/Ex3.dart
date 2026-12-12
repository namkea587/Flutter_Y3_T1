import 'package:flutter/material.dart';

enum Product {
  dart(
    image: "../assets/assets/ex3/dart.png",
    title: "Dart",
    description:"The best object language",
  ),

  flutter(
    image: "../assets/assets/ex3/flutter.png",
    title: "Flutter",
    description:"The best movile widget library",
  ),

  firebase(
    image: "../assets/assets/ex3/firebase.png",
    title: "Firebase",
    description:"The best cloaud database",
  );

  final String image;
  final String title;
  final String description;

  const Product({
    required this.image,
    required this.title,
    required this.description,
  });
}


class ProductCard extends StatelessWidget {
  final Product product;
  const ProductCard({super.key, required this.product,});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(10),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(15),

        child: Column(
          children: [
            // Product image
            Image.asset(product.image, height: 120, width: 120, fit: BoxFit.contain,),
            const SizedBox(height: 10),
            // Product title
            Text( product.title, style: const TextStyle(fontSize: 20,),),
            const SizedBox(height: 5),
            // Product description
            Text(
              product.description,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class ProductPage extends StatelessWidget {
  const ProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Products"),
      ),
      body: ListView(
        children: const [
          ProductCard(
            product: Product.dart,
          ),
          ProductCard(
            product: Product.flutter,
          ),
          ProductCard(
            product: Product.firebase,
          ),
        ],
      ),
    );
  }
}
void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ProductPage(),
    ),
  );
}
