import '../../domain/entities/article.dart';

abstract class NewsState {}

/// الحالة الابتدائية قبل أي حاجة
class NewsInitial extends NewsState {}

/// لما يكون بيجيب الداتا
class NewsLoading extends NewsState {}

/// لما الداتا تيجي بنجاح
class NewsLoaded extends NewsState {
  final List<Article> articles;
  NewsLoaded(this.articles);
}

/// لما يحصل خطأ (نت أو سيرفر)
class NewsError extends NewsState {
  final String message;
  NewsError(this.message);
}

/// حالة فاضية (مثلاً لما البحث ميرجعش نتايج)
class NewsEmpty extends NewsState {}