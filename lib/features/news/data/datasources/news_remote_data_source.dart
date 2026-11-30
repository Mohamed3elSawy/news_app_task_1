import 'package:flutter_clean_starter/features/news/data/datasources/news_endpoint.dart';

import '../../../../core/network/dio_client.dart';
import '../../../../core/error/exceptions.dart';
import '../models/article_model.dart';

abstract class NewsRemoteDataSource {
  Future<List<ArticleModel>> getTopHeadlines({required String category, required int page});
  Future<List<ArticleModel>> searchNews({required String query, required int page});
}

class NewsRemoteDataSourceImpl implements NewsRemoteDataSource {
  final DioClient dioClient;

  NewsRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<List<ArticleModel>> getTopHeadlines({required String category, required int page}) async {
    try {
      final response = await dioClient.get(
        ApiEndpoints.topHeadlines,
        queryParameters: {
          'category': category,
          'page': page,
        },
      );
      
      final List articlesJson = response.data['articles'] ?? [];
      return articlesJson.map((json) => ArticleModel.fromJson(json)).toList();
    } on ServerException {
      rethrow;
    } on NetworkException {
      rethrow;
    } catch (e) {
      throw const ServerException(message: 'Failed to load news');
    }
  }

  @override
  Future<List<ArticleModel>> searchNews({required String query, required int page}) async {
    try {
      final response = await dioClient.get(
        ApiEndpoints.everything,
        queryParameters: {
          'q': query,
          'page': page,
          'sortBy': 'publishedAt',
        },
      );
      
      final List articlesJson = response.data['articles'] ?? [];
      return articlesJson.map((json) => ArticleModel.fromJson(json)).toList();
    } on ServerException {
      rethrow;
    } on NetworkException {
      rethrow;
    } catch (e) {
      throw const ServerException(message: 'Failed to search news');
    }
  }
}