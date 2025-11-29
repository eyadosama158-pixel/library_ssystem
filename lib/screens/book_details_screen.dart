import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/book.dart';
import '../providers/library_state.dart';
import '../widgets/app_search_delegate.dart';

class BookDetailsScreen extends StatelessWidget {
  final Book book;
  const BookDetailsScreen({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<LibraryState>(context);
    final author = state.findAuthor(book.authorId);
    final category = state.findCategory(book.categoryId);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Book Details'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              showSearch(
                context: context,
                delegate: AppSearchDelegate(state, initialIndex: 0),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (book.imageUrl != null && book.imageUrl!.isNotEmpty)
              Center(
                child: Container(
                  constraints: const BoxConstraints(maxHeight: 300),
                  child: Image.network(
                    book.imageUrl!,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return const SizedBox.shrink();
                    },
                  ),
                ),
              ),
            const SizedBox(height: 16),
            Text(
              'Title: ${book.title}',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text('Author: ${author?.fullName ?? 'Unknown'}'),
            Text('Category: ${category?.title ?? 'Unknown'}'),
            Text('Publication Year: ${book.publicationYear}'),
            const SizedBox(height: 12),
            Text('Total Copies: ${book.totalCopies}'),
            Text('Available Copies: ${book.availableCopies}'),
          ],
        ),
      ),
    );
  }
}
