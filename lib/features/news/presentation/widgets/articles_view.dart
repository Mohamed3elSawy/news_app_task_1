
import 'package:material_ui/material_ui.dart';

import '../../../../core/utils/responsive.dart';
import '../../domain/entities/article.dart';
import '../pages/article_details_page.dart';
import 'article_card.dart';

class ArticlesView extends StatelessWidget {
  final List<Article> articles;

  const ArticlesView({super.key, required this.articles});

  void _open(BuildContext context, Article article) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => ArticleDetailsPage(article: article)),
    );
  }

  Widget _grid(BuildContext context, {required double padding}) {
    return GridView.builder(
      padding: EdgeInsets.all(padding),
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 420,
        mainAxisExtent: 400,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemCount: articles.length,
      itemBuilder: (_, i) => ArticleCard(
        article: articles[i],
        fillHeight: true,
        onTap: () => _open(context, articles[i]),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobile: (_) => ListView.builder(
        padding: const EdgeInsets.only(bottom: 16),
        itemCount: articles.length,
        itemBuilder: (_, i) => ArticleCard(
          article: articles[i],
          onTap: () => _open(context, articles[i]),
        ),
      ),
      tablet: (_) => _grid(context, padding: 16),
      desktop: (_) => _grid(context, padding: 20),
    );
  }
}