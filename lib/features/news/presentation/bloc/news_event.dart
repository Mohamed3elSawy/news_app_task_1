abstract class NewsEvent {}

/// بيتنفذ أول ما التطبيق يفتح أو لما المستخدم يختار تصنيف معين
class GetTopHeadlinesEvent extends NewsEvent {
  final String category;
  GetTopHeadlinesEvent({required this.category});
}

/// بيتنفذ لما المستخدم يدور على كلمة معينة
class SearchNewsEvent extends NewsEvent {
  final String query;
  SearchNewsEvent({required this.query});
}