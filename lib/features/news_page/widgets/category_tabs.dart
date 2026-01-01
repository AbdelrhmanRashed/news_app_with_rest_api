import 'package:flutter/material.dart';
import 'package:mobile/core/resources/app_colors.dart';
import 'package:mobile/features/Search_page/search_result/search_result.dart';

class CategoriesTabs extends StatefulWidget {
  const CategoriesTabs({super.key});

  @override
  State<CategoriesTabs> createState() => _CategoriesTabsState();
}

class _CategoriesTabsState extends State<CategoriesTabs> {
  int selectedIndex = 0;

  final List<String> categories = [
    "travel",
    "Technology",
    "Business",
    "Entertainment",
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (context, index) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          return  ChoiceChip(
              label: Text(categories[index]),
              selected: selectedIndex == index,
              onSelected: (value) {
                setState(() {
                  selectedIndex = index;
                });

                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) =>
                        SearchResult(query: categories[index]),
                  ),
                );
              },
              selectedColor: Color(0xffFFA500),
              backgroundColor: Colors.white,
              labelStyle: TextStyle(
                fontSize: 16,
                color: AppColors.textColor,
                fontWeight: FontWeight.w500,
              ),
              showCheckmark: false,
              shape: StadiumBorder(
                side: BorderSide(
                  color: selectedIndex == index
                      ? Color(0xffFFA500)
                      : AppColors.textColor,
                ),
              ),
            );
        },
      ),
    );
  }
}
