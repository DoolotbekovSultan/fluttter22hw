// ===============================================================
// КАСТОМНЫЙ ВИДЖЕТ — КАРТОЧКА ТОВАРА
// ===============================================================

import 'package:flutter/material.dart';
import 'package:flutter22hw/constants.dart';

class ProductCard extends StatelessWidget {
  final String image;
  final String title;
  final int rating;
  final String category;
  final String price;
  final bool sale;

  ProductCard({
    required this.image,
    required this.title,
    required this.rating,
    required this.category,
    required this.price,
    this.sale = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 8),
      padding: EdgeInsets.all(Constants.paddingSize),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.blue, width: 2.0),
        borderRadius: BorderRadius.circular(Constants.cardRadius),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 3)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // -------- STACK: картинка + SALE badge -------------
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  image,
                  height: Constants.imageHeight,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    height: Constants.imageHeight,
                    color: Colors.red,
                    child: Center(child: Text('Ошибка')),
                  ),
                ),
              ),
              // Плашка SALE
              if (sale)
                Positioned(
                  top: 8,
                  left: 8,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      "SALE",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          SizedBox(height: 10),
          // -------- Название + цена (Flexible + Spacer) -------
          Row(
            children: [
              Flexible(
                child: Text(
                  title,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  maxLines: 1,
                  overflow: TextOverflow.visible,
                  softWrap: true,
                ),
              ),
              Spacer(),
              Text(
                price,
                style: TextStyle(
                  fontSize: 14,
                  color: Constants.priceColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          SizedBox(height: 8),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.blue,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(category, style: TextStyle(color: Colors.white)),
          ),
          SizedBox(height: 8),
          Row(
            mainAxisAlignment: .center,
            children: List.generate(
              5,
              (index) => Icon(
                index <= rating ? Icons.star : Icons.star_border_outlined,
                color: Colors.yellow,
              ),
            ),
          ),
          SizedBox(height: 8),
          Align(
            alignment: Alignment.bottomCenter,
            child: ElevatedButton(onPressed: () {}, child: Text('Купить')),
          ),
          SizedBox(height: 8),
          OutlinedButton(
            onPressed: () {
              // Пока пусто
            },
            child: Text("В избранное"),
          ),
        ],
      ),
    );
  }
}
