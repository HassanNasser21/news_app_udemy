import 'package:flutter/material.dart';
import 'package:news_app/models/article_model.dart';
import 'package:news_app/services/news_service.dart';
import 'package:news_app/widgets/news_items_list.dart';

class NewsListViewBuilder extends StatefulWidget {
  final String category;
  const NewsListViewBuilder({Key? key, required this.category}) : super(key: key);
  @override
  State<NewsListViewBuilder> createState() => _NewsListViewBuilderState();
}

var future;

class _NewsListViewBuilderState extends State<NewsListViewBuilder> {
  @override
  void initState() {
    future = NewsService().getNews( category: widget.category);
    super.initState();
  }

  /*
  bool isLoading = true;
  List<ArticleModel> articles = [];
  @override
  void initState() {
    Getgeneralnews();
    super.initState();
  }

  Future<void> Getgeneralnews() async {
    NewsService newsService = NewsService();
    articles = await newsService.getNews();
    isLoading = false;
    setState(() {});
  }
*/
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<ArticleModel>>(
        future: future,
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return NewsItemsList(articles: snapshot.data!);
          } else if (snapshot.hasError) {
            return SliverToBoxAdapter(
                child: const Center(
              child: Text('No Data'),
            ));
          } else {
            return SliverToBoxAdapter(
                child: const Center(child: CircularProgressIndicator()));
          }
        });

    /*
    return isLoading
        ? SliverToBoxAdapter(
            child: const Center(child: CircularProgressIndicator()))
        : articles.isNotEmpty
            ? NewsItemsList(articles: articles)
            : SliverToBoxAdapter(
                child: const Center(
                child: Text('No Data'),
              ));
              */
  }
}
