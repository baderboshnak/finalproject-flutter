import 'package:flutter/material.dart';

import '../models/book_model.dart';
import '../services/book_service.dart';
import '../widgets/book_tile.dart';

class BookListPage extends StatelessWidget {
  BookListPage({super.key, required this.ageGroup, required this.format});

  final String ageGroup;
  final String format;
  final BookService _bookService = BookService();

  String get _ageTitle => 'Ages $ageGroup';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_ageTitle)),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                children: [
                  Icon(
                    format == 'PDF' ? Icons.picture_as_pdf : Icons.description,
                    color: format == 'PDF' ? Colors.red : Colors.blue,
                    size: 34,
                  ),
                  const SizedBox(width: 10),
                  Text(
                    '$format Books',
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Expanded(
                child: StreamBuilder<List<BookModel>>(
                  stream: _bookService.getBooks(
                    ageGroup: ageGroup,
                    format: format,
                  ),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (snapshot.hasError) {
                      return const Center(
                        child: Text(
                          'Could not load books.',
                          style: TextStyle(fontSize: 18),
                          textAlign: TextAlign.center,
                        ),
                      );
                    }

                    final books = snapshot.data ?? <BookModel>[];

                    if (books.isEmpty) {
                      return const Center(
                        child: Text(
                          'No books available for this age group.',
                          style: TextStyle(fontSize: 20),
                          textAlign: TextAlign.center,
                        ),
                      );
                    }

                    return ListView.separated(
                      itemCount: books.length,
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: 12),
                      itemBuilder: (context, index) {
                        return BookTile(
                          key: ValueKey(books[index].id),
                          book: books[index],
                        );
                      },
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  onPressed: () => _showAddBookDialog(context),
                  child: const Text('Upload Book'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _showAddBookDialog(BuildContext context) async {
    final formKey = GlobalKey<FormState>();
    final titleController = TextEditingController();
    final languageController = TextEditingController(text: 'English');
    final descriptionController = TextEditingController();
    var isSaving = false;

    await showDialog<void>(
      context: context,
      barrierDismissible: !isSaving,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            Future<void> saveBook() async {
              if (!formKey.currentState!.validate()) {
                return;
              }

              setDialogState(() {
                isSaving = true;
              });

              final book = BookModel(
                id: '',
                title: titleController.text.trim(),
                ageGroup: ageGroup,
                language: languageController.text.trim(),
                formats: [format],
                description: descriptionController.text.trim(),
              );

              try {
                await _bookService.addBook(book);

                if (dialogContext.mounted) {
                  Navigator.of(dialogContext).pop();
                }
              } catch (_) {
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Could not save book.')),
                  );
                }

                setDialogState(() {
                  isSaving = false;
                });
              }
            }

            return AlertDialog(
              title: const Text('Upload Book'),
              content: SingleChildScrollView(
                child: Form(
                  key: formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextFormField(
                        controller: titleController,
                        decoration: const InputDecoration(labelText: 'Title'),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Enter a title';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: languageController,
                        decoration: const InputDecoration(
                          labelText: 'Language',
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Enter a language';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: descriptionController,
                        decoration: const InputDecoration(
                          labelText: 'Description',
                        ),
                        maxLines: 3,
                      ),
                    ],
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: isSaving
                      ? null
                      : () => Navigator.of(dialogContext).pop(),
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: isSaving ? null : saveBook,
                  child: isSaving
                      ? const SizedBox(
                          height: 18,
                          width: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Text('Save'),
                ),
              ],
            );
          },
        );
      },
    );

    titleController.dispose();
    languageController.dispose();
    descriptionController.dispose();
  }
}
