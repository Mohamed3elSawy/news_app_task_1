import 'package:equatable/equatable.dart';

class Article extends Equatable {
  final String sourceName;
  final String title;
  final String description;
  final String url;
  final String urlToImage;
  final DateTime publishedAt;
  final String content;

  const Article({
    required this.sourceName,
    required this.title,
    required this.description,
    required this.url,
    required this.urlToImage,
    required this.publishedAt,
    required this.content,
  });

  @override
  List<Object?> get props => [
        sourceName,
        title,
        description,
        url,
        urlToImage,
        publishedAt,
        content,
      ];
}