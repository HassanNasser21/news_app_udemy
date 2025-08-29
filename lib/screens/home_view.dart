
import 'package:flutter/material.dart';
import 'package:news_app/models/article_model.dart';
import 'package:news_app/services/news_service.dart';
import 'package:news_app/widgets/categories_list.dart';
import 'package:news_app/widgets/news_items_list.dart';
import 'package:news_app/widgets/search_field.dart';
// Ensure this import matches your project structure

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  _HomeViewState createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  TextEditingController _searchController = TextEditingController();
  String searchText = '';
  List<ArticleModel> newsArticles = [];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _fetchNews(String category) async {
    try {
      final articles = await NewsService().getNews(category: category);
      setState(() {
        newsArticles = articles;
      });
    } catch (e) {
      print(e);
    }
  }

  @override
  void initState() {
    super.initState();
    _fetchNews('general'); // Fetch initial news
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'News',
              style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
            ),
            Text(
              'Cloud',
              style: TextStyle(color: Colors.orange, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: SearchField(
                controller: _searchController,
                onChanged: (text) {
                  setState(() {
                    searchText = text;
                  });
                  _fetchNews(searchText.isEmpty ? 'general' : searchText); // Fetch news based on search text
                },
              ),
            ),
            SliverToBoxAdapter(
              child: CategoriesList(),
            ),
            SliverToBoxAdapter(
              child: SizedBox(
                height: 16,
              ),
            ),
            NewsItemsList(
              articles: newsArticles,
            ),
          ],
        ),
      ),
    );
  }
}
