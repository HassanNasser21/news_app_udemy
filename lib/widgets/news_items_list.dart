import 'package:flutter/material.dart';
import 'package:news_app/models/article_model.dart';
import 'package:news_app/widgets/new_item.dart';

class NewsItemsList extends StatelessWidget {
const  NewsItemsList({super.key, required this.articles});
final List<ArticleModel> articles;
  @override
  Widget build(BuildContext context) {
    return  SliverList(
            delegate: SliverChildBuilderDelegate(
              childCount: articles.length,
              (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: NewItem(article: articles[index]),
                );
              },
            ),
          );
  }
}