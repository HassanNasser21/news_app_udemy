import 'package:flutter/material.dart';
import 'package:news_app/screens/home_view.dart';
import 'package:news_app/services/news_service.dart';

void main() {
  runApp(const NewsApp());
  NewsService newsService = NewsService();
}

class NewsApp extends StatelessWidget {
  const NewsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: HomeView(),
      debugShowCheckedModeBanner: false,
    );
  }
}
