import 'package:dartz/dartz.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/article.dart';
import '../../domain/repositories/news_repository.dart';
import '../datasources/news_remote_data_source.dart';

class NewsRepositoryImpl implements NewsRepository {
  final NewsRemoteDataSource remoteDataSource;

  NewsRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<Article>>> getTopHeadlines({
    required String category,
    int page = 1,
  }) async {
    try {
      final remoteArticles = await remoteDataSource.getTopHeadlines(
        category: category,
        page: page,
      );
      return Right(remoteArticles);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message, statusCode: e.statusCode));
    } on NetworkException {
      return const Left(NetworkFailure());
    }
  }

  @override
  Future<Either<Failure, List<Article>>> searchNews({
    required String query,
    int page = 1,
  }) async {
    try {
      final remoteArticles = await remoteDataSource.searchNews(
        query: query,
        page: page,
      );
      return Right(remoteArticles);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message, statusCode: e.statusCode));
    } on NetworkException {
      return const Left(NetworkFailure());
    }
  }
}