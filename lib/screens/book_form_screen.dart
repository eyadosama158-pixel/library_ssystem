import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../providers/library_state.dart';
import '../models/book.dart';
import '../models/category.dart';

class BookFormScreen extends StatefulWidget {
  final Book? book;
  const BookFormScreen({super.key, this.book});

  @override
  State<BookFormScreen> createState() => _BookFormScreenState();
}

class _BookFormScreenState extends State<BookFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleCtrl;
  late TextEditingController _priceCtrl;
  late TextEditingController _yearCtrl;
  late TextEditingController _copiesCtrl;
  late TextEditingController _authorFirstCtrl;
  late TextEditingController _authorLastCtrl;
  late TextEditingController _imageUrlCtrl;

  int? _categoryId;

  @override
  void initState() {
    super.initState();
    final b = widget.book;
    _titleCtrl = TextEditingController(text: b?.title ?? '');
    _priceCtrl = TextEditingController(text: b?.price.toString() ?? '');
    _yearCtrl =
        TextEditingController(text: b?.publicationYear.toString() ?? '');
    _copiesCtrl =
        TextEditingController(text: b?.totalCopies.toString() ?? '');
    _imageUrlCtrl = TextEditingController(text: b?.imageUrl ?? '');

    if (b != null) {
      _categoryId = b.categoryId;
      // Pre-fill author name
      // We need context to access provider, but initState happens before context is fully available for Provider.of
      // However, we can use a post-frame callback or just do a quick lookup if we had access to state.
      // Since we don't have easy access to state here without context, we'll do it in didChangeDependencies or build.
      // BUT, for simplicity in this specific app structure, we can just wait for build.
      // Actually, let's just use the ID to find it in the build method if needed, OR
      // better yet, let's fetch it in didChangeDependencies.
    }
  }

  bool _initAuthor = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initAuthor && widget.book != null) {
      final state = Provider.of<LibraryState>(context, listen: false);
      final author = state.findAuthor(widget.book!.authorId);
      if (author != null) {
        _authorFirstCtrl = TextEditingController(text: author.firstName);
        _authorLastCtrl = TextEditingController(text: author.lastName);
      } else {
        _authorFirstCtrl = TextEditingController();
        _authorLastCtrl = TextEditingController();
      }
      _initAuthor = true;
    } else if (!_initAuthor) {
      _authorFirstCtrl = TextEditingController();
      _authorLastCtrl = TextEditingController();
      _initAuthor = true;
    }
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _priceCtrl.dispose();
    _yearCtrl.dispose();
    _copiesCtrl.dispose();
    _authorFirstCtrl.dispose();
    _authorLastCtrl.dispose();
    _imageUrlCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<LibraryState>(context);
    final categories = state.categories;
    final isEdit = widget.book != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Edit Book' : 'Add Book'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _titleCtrl,
                decoration: const InputDecoration(labelText: 'Title'),
                validator: (v) => v == null || v.isEmpty ? 'Required' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _imageUrlCtrl,
                decoration: const InputDecoration(
                  labelText: 'Cover Image URL',
                  hintText: 'https://example.com/image.jpg',
                ),
                keyboardType: TextInputType.url,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _authorFirstCtrl,
                      decoration:
                          const InputDecoration(labelText: 'Author First Name'),
                      textCapitalization: TextCapitalization.words,
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z]')),
                      ],
                      validator: (v) =>
                          v == null || v.isEmpty ? 'Required' : null,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextFormField(
                      controller: _authorLastCtrl,
                      decoration:
                          const InputDecoration(labelText: 'Author Last Name'),
                      textCapitalization: TextCapitalization.words,
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z]')),
                      ],
                      validator: (v) =>
                          v == null || v.isEmpty ? 'Required' : null,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<int>(
                value: _categoryId,
                items: state.categories
                    .map(
                      (c) => DropdownMenuItem(
                        value: c.id,
                        child: Text(c.title),
                      ),
                    )
                    .toList(),
                decoration: const InputDecoration(labelText: 'Category'),
                onChanged: (val) => setState(() => _categoryId = val),
                validator: (v) => v == null ? 'Select category' : null,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _priceCtrl,
                      decoration: const InputDecoration(labelText: 'Price'),
                      keyboardType:
                          const TextInputType.numberWithOptions(decimal: true),
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(
                            RegExp(r'^\d+\.?\d{0,2}')),
                      ],
                      validator: (v) =>
                          v == null || v.isEmpty ? 'Required' : null,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextFormField(
                      controller: _yearCtrl,
                      decoration: const InputDecoration(labelText: 'Year'),
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      maxLength: 4,
                      validator: (v) =>
                          v == null || v.isEmpty ? 'Required' : null,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _copiesCtrl,
                decoration: const InputDecoration(labelText: 'Total Copies'),
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                validator: (v) => v == null || v.isEmpty ? 'Required' : null,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  if (!_formKey.currentState!.validate()) return;

                  final title = _titleCtrl.text.trim();
                  final price = double.parse(_priceCtrl.text.trim());
                  final year = int.parse(_yearCtrl.text.trim());
                  final copies = int.parse(_copiesCtrl.text.trim());
                  final imageUrl = _imageUrlCtrl.text.trim();

                  // Get or create author
                  final authorId = state.getOrCreateAuthor(
                    _authorFirstCtrl.text.trim(),
                    _authorLastCtrl.text.trim(),
                  );

                  if (isEdit) {
                    final b = widget.book!;
                    final updated = Book(
                      id: b.id,
                      title: title,
                      price: price,
                      publicationYear: year,
                      totalCopies: copies,
                      availableCopies: b.availableCopies +
                          (copies - b.totalCopies), // Adjust available
                      authorId: authorId,
                      categoryId: _categoryId!,
                      imageUrl: imageUrl.isEmpty ? null : imageUrl,
                    );
                    state.updateBook(updated);
                  } else {
                    state.createBook(
                      title: title,
                      price: price,
                      year: year,
                      totalCopies: copies,
                      authorId: authorId,
                      categoryId: _categoryId!,
                      imageUrl: imageUrl.isEmpty ? null : imageUrl,
                    );
                  }
                  Navigator.of(context).pop();
                },
                child: Text(isEdit ? 'Save Changes' : 'Add Book'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
