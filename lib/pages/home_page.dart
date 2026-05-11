import 'package:flutter/material.dart';
import 'package:news_cloud/widgets/categories_list_view.dart';
import 'package:news_cloud/widgets/news_list_view_builder.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        physics: BouncingScrollPhysics(),
        slivers: [
          MyAppBarWidget(),
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: 8),
            sliver: SliverToBoxAdapter(child: CategoriesListView()),
          ),
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: 8),
            sliver: SliverToBoxAdapter(child: SizedBox(height: 8)),
          ),
          SliverPadding(padding: EdgeInsets.symmetric(horizontal: 8)),
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: 8),
            sliver: NewsListViewBuilder(category: 'general'),
          ),
        ],
      ),
    );
  }
}

class MyAppBarWidget extends StatelessWidget {
  const MyAppBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 80,
      backgroundColor: const Color.fromARGB(255, 241, 240, 240),
      floating: true,
      snap: true,
      flexibleSpace: FlexibleSpaceBar(
        stretchModes: [StretchMode.zoomBackground, StretchMode.blurBackground],
        centerTitle: true,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'News',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 28),
            ),
            const Text(
              'Cloud',
              style: TextStyle(
                color: Colors.amber,
                fontWeight: FontWeight.bold,
                fontSize: 28,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
