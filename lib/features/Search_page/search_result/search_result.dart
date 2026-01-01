import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile/core/resources/app_colors.dart';
import 'package:mobile/features/Search_page/search_result/widgets/search_item.dart';
import 'package:mobile/features/details_page/details.dart';
import 'package:mobile/features/home_cubit.dart';

class SearchResult extends StatelessWidget {
  const SearchResult({super.key, required this.query});
  final String query;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HomeCubit()..searchResultData(query),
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
              child: Center(
                child: GestureDetector(
                  onTap: () {
                    Navigator.of(context).pop(context);
                  },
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
            "Search results",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
          ),
          centerTitle: true,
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
                padding: const EdgeInsets.all(32.0),
                child: ListView.separated(
                  itemBuilder: (context, index) => GestureDetector(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) =>
                              Details(model: state.model[index]),
                        ),
                      );
                    },
                    child: SearchItem(
                      title: state.model[index].title ?? "title",
                      author: state.model[index].author ?? "author",
                      date: state.model[index].publishedAt ?? "date",
                      imageUrl: state.model[index].urlToImage ?? "",
                    ),
                  ),
                  separatorBuilder: (context, index) => SizedBox(),
                  itemCount: state.model.length,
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
