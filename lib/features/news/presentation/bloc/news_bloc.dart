import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/get_top_headlines.dart';
import '../../domain/usecases/search_news.dart';
import 'news_event.dart'; 
import 'news_state.dart';

class NewsBloc extends Bloc<NewsEvent, NewsState> {
  final GetTopHeadlines getTopHeadlines;
  final SearchNews searchNews;

  NewsBloc({
    required this.getTopHeadlines,
    required this.searchNews,
  }) : super(NewsInitial()) {
    
    // 1. الاستماع لحدث جلب الأخبار الرئيسية
    on<GetTopHeadlinesEvent>((event, emit) async {
      emit(NewsLoading());
      final result = await getTopHeadlines(
        TopHeadlinesParams(category: event.category),
      );
      result.fold(
        (failure) => emit(NewsError(failure.message)),
        (articles) {
          if (articles.isEmpty) {
            emit(NewsEmpty());
          } else {
            emit(NewsLoaded(articles));
          }
        },
      );
    });

    // 2. الاستماع لحدث البحث
    on<SearchNewsEvent>((event, emit) async {
      emit(NewsLoading());
      final result = await searchNews(
        SearchNewsParams(query: event.query),
      );
      result.fold(
        (failure) => emit(NewsError(failure.message)),
        (articles) {
          if (articles.isEmpty) {
            emit(NewsEmpty());
          } else {
            emit(NewsLoaded(articles));
          }
        },
      );
    });
  }
}