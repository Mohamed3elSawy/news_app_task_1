import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/entities/article.dart';

class ArticleCard extends StatelessWidget {
  final Article article;
  final VoidCallback onTap;

  /// true داخل الـ Grid: الصورة تاخد المساحة المتبقية
  /// false داخل الـ ListView: ارتفاع الصورة ثابت
  final bool fillHeight;

  const ArticleCard({
    super.key,
    required this.article,
    required this.onTap,
    this.fillHeight = false,
  });

  static const double _listImageHeight = 220;

  Widget _placeholder() => Container(
    color: Colors.grey.shade800,
    child: const Center(
      child: Icon(Icons.image_not_supported, size: 50, color: Colors.white70),
    ),
  );

  Widget _image() {
    if (article.urlToImage.isEmpty) return _placeholder();
    return Image.network(
      article.urlToImage,
      width: double.infinity,
      height: double.infinity,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => _placeholder(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final details = Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            article.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          if (article.description.isNotEmpty) ...[
            Text(
              article.description,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 12),
          ],
          Row(
            children: [
              Expanded(
                child: Text(
                  article.sourceName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                DateFormat('MMM dd').format(article.publishedAt),
                style: theme.textTheme.bodySmall,
              ),
            ],
          ),
        ],
      ),
    );

    return Card(
      elevation: 3,
      margin: const EdgeInsets.all(8),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: fillHeight ? MainAxisSize.max : MainAxisSize.min,
          children: [
            if (fillHeight)
              Expanded(child: _image())
            else
              SizedBox(height: _listImageHeight, child: _image()),
            details,
          ],
        ),
      ),
    );
  }
}
