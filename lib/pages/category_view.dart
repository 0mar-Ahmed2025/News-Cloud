import 'package:flutter/material.dart';
import 'package:news_cloud/models/category_model.dart';
import 'package:news_cloud/widgets/news_list_view_builder.dart';

class CategoryView extends StatelessWidget {
  const CategoryView({super.key, required this.category});

  final CategoryModel category;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(left: 8, right: 8),
        child: CustomScrollView(
          physics: BouncingScrollPhysics(),
          slivers: [
            PagesAppBar(pageName: category.categoryName),
            NewsListViewBuilder(category: category.categoryName),
          ],
        ),
      ),
    );
  }
}

class PagesAppBar extends StatelessWidget {
  const PagesAppBar({super.key, required this.pageName});

  final String pageName;

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 80,
      backgroundColor: const Color.fromARGB(255, 241, 240, 240),
      floating: true,
      snap: true,
      flexibleSpace: FlexibleSpaceBar(
        centerTitle: true,
        title: Text(
          pageName,
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 28,
          ),
        ),
      ),
    );
  }
}
