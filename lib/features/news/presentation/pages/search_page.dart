import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../bloc/news_bloc.dart';
import '../bloc/news_event.dart';
import '../bloc/news_state.dart';
import '../widgets/articles_view.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _search(String value) {
    final query = value.trim();
    if (query.isEmpty) return;
    context.read<NewsBloc>().add(SearchNewsEvent(query: query));
  }

  Widget _message(BuildContext context, String text, {bool isError = false}) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyLarge?.copyWith(
            color: isError
                ? theme.colorScheme.error
                : theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Search News')),
      body: Column(
        children: [
          // حقل البحث بأقصى عرض علشان ما يتمددش على الشاشات الكبيرة
          Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 700),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: TextField(
                  controller: _controller,
                  textInputAction: TextInputAction.search,
                  decoration: const InputDecoration(
                    hintText: 'Search for news...',
                    prefixIcon: Icon(Icons.search),
                  ),
                  onSubmitted: _search,
                ),
              ),
            ),
          ),

          Expanded(
            child: BlocBuilder<NewsBloc, NewsState>(
              builder: (context, state) {
                if (state is NewsLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (state is NewsError) {
                  return _message(context, state.message, isError: true);
                }

                if (state is NewsEmpty) {
                  return _message(context, 'No articles found');
                }

                if (state is NewsLoaded) {
                  return ArticlesView(articles: state.articles);
                }

                return _message(context, 'Search for any topic');
              },
            ),
          ),
        ],
      ),
    );
  }
}