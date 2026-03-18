import 'package:flutter/material.dart';
import 'package:flutter22hw/product_card.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: Text("Товары"), backgroundColor: Colors.yellow),
        body: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: ProductCard(
                      image: "images/nike.jpg",
                      title: "Nike Air Max",
                      category: 'Shoes',
                      rating: 3,
                      price: "\$120",
                      sale: true,
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: ProductCard(
                      category: "Bags",
                      image: "images/leatherbag.jpg",
                      title: "Leather Bag",
                      rating: 5,
                      price: "\$85",
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: ProductCard(
                      image: "images/headphones.jpg",
                      title: "Headphones",
                      price: "\$210",
                      rating: 2,
                      category: 'Audio',
                      sale: true,
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: ProductCard(
                      image: "images/shoes.jpg",
                      title: "Shoes",
                      rating: 4,
                      category: 'Gadgets',
                      price: "\$150",
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
