import 'package:flutter_clean_starter/features/news/data/datasources/news_endpoint.dart';
import 'package:get_it/get_it.dart';

import '../network/dio_client.dart';

import '../../features/news/data/datasources/news_remote_data_source.dart';
import '../../features/news/data/repositories/news_repository_impl.dart';
import '../../features/news/domain/repositories/news_repository.dart';
import '../../features/news/domain/usecases/get_top_headlines.dart';
import '../../features/news/domain/usecases/search_news.dart';
import '../../features/news/presentation/bloc/news_bloc.dart'; 

/// Global Service Locator instance shared across the application.
final GetIt sl = GetIt.instance;

Future<void> init() async {
  // ===========================================================================
  // Features
  // ===========================================================================
  
  // Feature: News
  // BLoC / Cubit -> registerFactory 
  sl.registerFactory(
    () => NewsBloc(
      getTopHeadlines: sl(),
      searchNews: sl(),
    ),
  );

  // UseCases -> registerLazySingleton
  sl.registerLazySingleton(() => GetTopHeadlines(sl()));
  sl.registerLazySingleton(() => SearchNews(sl()));

  // Repository -> registerLazySingleton
  sl.registerLazySingleton<NewsRepository>(
    () => NewsRepositoryImpl(remoteDataSource: sl()),
  );

  // DataSources -> registerLazySingleton
  sl.registerLazySingleton<NewsRemoteDataSource>(
    () => NewsRemoteDataSourceImpl(dioClient: sl()),
  );

  // ===========================================================================
  // Core
  // ===========================================================================
  if (!sl.isRegistered<DioClient>()) {
    sl.registerLazySingleton<DioClient>(() => DioClient(baseUrl: ApiEndpoints.baseUrl));
  }
}