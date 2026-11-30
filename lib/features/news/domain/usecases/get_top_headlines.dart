import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/article.dart';
import '../repositories/news_repository.dart';

class GetTopHeadlines implements UseCase<List<Article>, TopHeadlinesParams> {
  final NewsRepository repository;

  GetTopHeadlines(this.repository);

  @override
  Future<Either<Failure, List<Article>>> call(TopHeadlinesParams params) {
    return repository.getTopHeadlines(
      category: params.category,
      page: params.page,
    );
  }
}

class TopHeadlinesParams {
  final String category;
  final int page;

  TopHeadlinesParams({required this.category, this.page = 1});
}