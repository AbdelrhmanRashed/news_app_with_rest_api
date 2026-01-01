import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile/core/resources/app_colors.dart';
import 'package:mobile/core/resources/app_icons.dart';
import 'package:mobile/features/Search_page/search.dart';
import 'package:mobile/features/details_page/details.dart';
import 'package:mobile/features/home_cubit.dart';
import 'package:mobile/features/news_page/widgets/category_tabs.dart';
import 'package:mobile/features/news_page/widgets/news_item.dart';
import 'package:flutter_svg/flutter_svg.dart';

class NewsScreen extends StatelessWidget {
  const NewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeCubit()..getArticlesData(),
      child: Scaffold(
        backgroundColor: Color(0xffFAF9F9),
        appBar: AppBar(
          actionsPadding: EdgeInsets.symmetric(horizontal: 16),
          backgroundColor: Color(0xffFAF9F9),
          surfaceTintColor: Colors.transparent,

          leading: Padding(
            padding: const EdgeInsets.only(left: 16),
            child: CircleAvatar(
              backgroundColor: Colors.white,
              radius: 20,
              child: SvgPicture.asset(
                AppIcons.menu,
                colorFilter: ColorFilter.mode(
                  AppColors.textColor,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ),

          actions: [
            GestureDetector(
              onTap: (){
                Navigator.of(context).push(MaterialPageRoute(builder: (context) => Search(),));
              },
              child: CircleAvatar(
                backgroundColor: Colors.white,
                radius: 20,
                child: SvgPicture.asset(
                  AppIcons.search,
                  colorFilter: ColorFilter.mode(
                    AppColors.textColor,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
            SizedBox(width: 9),
            CircleAvatar(
              backgroundColor: Colors.white,
              radius: 20,
              child: SvgPicture.asset(
                AppIcons.notification,

                colorFilter: ColorFilter.mode(
                  AppColors.textColor,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ],
        ),
        body: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            if (state is HomeLoading) {
              return Center(child: CircularProgressIndicator());
            }

            if (state is HomeFailure) {
              return Center(child: Text(state.msg));
            }

            if (state is HomeSuccess) {
              return Padding(
                padding: const EdgeInsets.all(17.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Breaking News",
                          style: TextStyle(
                            fontSize: 16,
                            color: AppColors.textColor,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          "Show More",
                          style: TextStyle(
                            fontSize: 12,
                            color: Color(0xff2C57F0),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    Image.network(state.model[0].urlToImage ?? ""),
                    SizedBox(height: 8),
                    CategoriesTabs(),
                    SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "News For You",
                          style: TextStyle(
                            fontSize: 16,
                            color: AppColors.textColor,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          "Show More",
                          style: TextStyle(
                            fontSize: 12,
                            color: Color(0xff2C57F0),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 6),
                    Expanded(
                      child: ListView.builder(
                        itemBuilder: (context, index) => GestureDetector(
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (context) =>
                                    Details(model: state.model[index + 1]),
                              ),
                            );
                          },
                          child: NewsItem(
                            imageUrl: state.model[index + 1].urlToImage ?? "",
                            title: state.model[index + 1].title ?? "Title",
                            content:
                                state.model[index + 1].description ?? "Content",
                            date: state.model[index + 1].publishedAt ?? "Date",
                          ),
                        ),
                        itemCount: state.model.length-1,
                      ),
                    ),
                  ],
                ),
              );
            }
            return SizedBox();
          },
        ),
      ),
    );
  }
}
