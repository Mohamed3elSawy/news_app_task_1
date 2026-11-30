import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/article.dart';
import '../repositories/news_repository.dart';

class SearchNews implements UseCase<List<Article>, SearchNewsParams> {
  final NewsRepository repository;

  SearchNews(this.repository);

  @override
  Future<Either<Failure, List<Article>>> call(SearchNewsParams params) {
    return repository.searchNews(
      query: params.query,
      page: params.page,
    );
  }
}

class SearchNewsParams {
  final String query;
  final int page;

  SearchNewsParams({required this.query, this.page = 1});
}