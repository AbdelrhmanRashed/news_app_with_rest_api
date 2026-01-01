import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile/model/home_model.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());

  final dio = Dio();
  final String apiKey = "d2ef1aaa15ce40d28d819201d76a24f4";

  Future<void> getArticlesData() async {
    try {
      emit(HomeLoading());

      final response = await dio.get(
        "https://newsapi.org/v2/everything",
        queryParameters: {
          "q": "everything",
          "apiKey": apiKey,
        },
      );

      final articles = response.data['articles'] as List;
      final data = articles
          .map((article) => ArticleModel.fromJson(article))
          .toList();

      emit(HomeSuccess(data));
    } on DioException catch (e) {
      emit(HomeFailure(e.message ?? "data not found"));
    }
  }

  Future<void> searchResultData(String query) async {
    try {
      emit(HomeLoading());
      final response = await dio.get(
        "https://newsapi.org/v2/everything",
        queryParameters: {
          "q": query,
          "apiKey": apiKey,
        },
      );

      final articles = response.data['articles'] as List;
      final data = articles
          .map((article) => ArticleModel.fromJson(article))
          .toList();
      emit(HomeSuccess(data));
    } on DioException catch (e) {
      emit(HomeFailure(e.message ?? "No results found!"));
    }
  }
}
