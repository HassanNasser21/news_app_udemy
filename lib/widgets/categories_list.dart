import 'package:flutter/material.dart';
import 'package:news_app/models/category_model.dart';
import 'package:news_app/widgets/category_card.dart';

class CategoriesList extends StatelessWidget {
  const CategoriesList({super.key});

  final List<CategoryModel> categories = const [
    CategoryModel(description: 'Business', image: 'assets/business.avif'),
    CategoryModel(description: 'Sports', image: 'assets/sports.avif'),
    CategoryModel(
        description: 'Entertainment', image: 'assets/entertaiment.avif'),
    CategoryModel(description: 'Health', image: 'assets/health.avif'),
    CategoryModel(description: 'Science', image: 'assets/science.avif'),
    CategoryModel(description: 'Technology', image: 'assets/technology.jpeg'),
    CategoryModel(description: 'General', image: 'assets/general.avif'),
  ];
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          return CategoryCard(object: categories[index]);
        },
      ),
    );
  }
}
