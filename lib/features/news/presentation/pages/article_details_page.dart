import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/utils/responsive.dart';
import '../../domain/entities/article.dart';

class ArticleDetailsPage extends StatelessWidget {
  final Article article;

  const ArticleDetailsPage({super.key, required this.article});

  static const double _maxContentWidth = 800;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isMobile = Responsive.isMobile(context);

    final imageHeight = isMobile ? 280.0 : 380.0;
    final horizontalPadding = isMobile ? 20.0 : 32.0;

    Widget imagePlaceholder() => Container(
      color: theme.colorScheme.surfaceContainerHighest,
      child: Center(
        child: Icon(
          Icons.article,
          size: 70,
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
    );

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: imageHeight,
            pinned: true,
            stretch: true,
            flexibleSpace: FlexibleSpaceBar(
              background: article.urlToImage.isNotEmpty
                  ? Image.network(
                      article.urlToImage,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => imagePlaceholder(),
                    )
                  : imagePlaceholder(),
            ),
          ),

          SliverToBoxAdapter(
            child: Align(
              alignment: Alignment.topCenter,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: _maxContentWidth),
                child: Padding(
                  padding: EdgeInsets.all(horizontalPadding),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        article.title,
                        style:
                            (isMobile
                                    ? theme.textTheme.headlineSmall
                                    : theme.textTheme.headlineMedium)
                                ?.copyWith(fontWeight: FontWeight.bold),
                      ),

                      const SizedBox(height: 16),

                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.primary.withValues(
                            alpha: .1,
                          ),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          article.sourceName,
                          style: theme.textTheme.labelLarge?.copyWith(
                            color: theme.colorScheme.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),

                      const SizedBox(height: 12),

                      Text(
                        DateFormat('MMM dd, yyyy').format(article.publishedAt),
                        style: theme.textTheme.bodySmall,
                      ),

                      const SizedBox(height: 24),

                      if (article.description.isNotEmpty) ...[
                        Text(
                          article.description,
                          style: theme.textTheme.titleMedium,
                        ),
                        const SizedBox(height: 20),
                      ],

                      Text(
                        article.content.trim().isNotEmpty
                            ? article.content
                            : article.description,
                        style: theme.textTheme.bodyLarge?.copyWith(height: 1.7),
                      ),

                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
