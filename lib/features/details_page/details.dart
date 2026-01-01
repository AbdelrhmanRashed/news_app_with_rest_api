import 'package:flutter/material.dart';
import 'package:mobile/core/resources/app_colors.dart';
import 'package:mobile/model/home_model.dart';

class Details extends StatelessWidget {
  const Details({super.key, required this.model});
  final ArticleModel model;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffFAF9F9),
      appBar: AppBar(
        backgroundColor: Color(0xffFAF9F9),

        actionsPadding: EdgeInsets.symmetric(horizontal: 16),
        surfaceTintColor: Colors.transparent,

        leading: Padding(
          padding: const EdgeInsets.only(left: 16),
          child: GestureDetector(
            onTap: () {
              Navigator.of(context).pop(context);
            },
            child: CircleAvatar(
              backgroundColor: Colors.white,
              radius: 20,
              child: Center(
                child: Icon(
                  Icons.arrow_back_ios,
                  size: 20,
                  color: AppColors.textColor,
                ),
              ),
            ),
          ),
        ),

        title: Text(
          "News Detail",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        ),
        centerTitle: true,
        actions: [
          CircleAvatar(
            backgroundColor: Colors.white,
            radius: 20,
            child: Icon(
              Icons.bookmark_border_outlined,
              size: 20,
              color: AppColors.textColor,
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(11.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.network(
             
              model.urlToImage ?? "",
              errorBuilder: (context, error, stackTrace) {
                return const Icon(
                  Icons.broken_image_outlined,
                  size: 40,
                  color: Colors.grey,
                );
              },
            ),
            SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    model.author ?? "author",
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                  ),
                  Row(
                    children: [
                      Icon(Icons.favorite_outline, size: 20, weight: 800),
                      SizedBox(width: 4),
                      Text(
                        "204",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              child: Text(
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                model.publishedAt ?? "date",
              ),
            ),
            SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              child: Text(
                model.title ?? "title",
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
            SizedBox(height: 33),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              child: Text(
                model.description ?? "Description",
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
