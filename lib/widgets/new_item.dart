import 'package:flutter/material.dart';
import 'package:news_app/models/article_model.dart';

class NewItem extends StatelessWidget {
  const NewItem({super.key,required this.article}); 
  final ArticleModel article;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.network(
            article.urlToImage??'https://images.wondershare.com/repairit/aticle/2021/07/resolve-images-not-showing-problem-1.jpg',
            fit: BoxFit.cover,
            height: 200,
            width: double.infinity,
          ),
        ),
        SizedBox(
          height: 12,
        ),
        Text(
          article.title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: Colors.black,
            fontSize: 19,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(
          height: 8,
        ),
        Text(
         article.subtitle??'No description',
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: const Color.fromARGB(255, 125, 125, 125),
            fontSize: 11,
          ),
        ),
      ],
    );
  }
}
