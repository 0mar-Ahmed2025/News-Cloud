import 'package:flutter/material.dart';
import 'package:news_cloud/models/category_model.dart';
import 'package:news_cloud/pages/category_view.dart';

class CategoryCard extends StatelessWidget {
  const CategoryCard({super.key, required this.card});

  final CategoryModel card;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) {
              return CategoryView(category: card);
            },
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.only(right: 8, top: 8),
        child: Container(
          height: 120,
          width: 200,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            image: DecorationImage(
              image: AssetImage(card.image),
              fit: BoxFit.fill,
            ),
          ),
          child: Center(
            child: Text(
              card.categoryName,
              style: TextStyle(
                fontSize: 28,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
