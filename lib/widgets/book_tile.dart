import 'package:flutter/material.dart';

import '../models/book_model.dart';

class BookTile extends StatefulWidget {
  const BookTile({super.key, required this.book});

  final BookModel book;

  @override
  State<BookTile> createState() => _BookTileState();
}

class _BookTileState extends State<BookTile> {
  bool _isReadyToOpen = false;
  bool _isLoading = false;

  Future<void> _getBook() async {
    setState(() {
      _isLoading = true;
    });

    await Future<void>.delayed(const Duration(seconds: 1));

    if (!mounted) {
      return;
    }

    setState(() {
      _isReadyToOpen = true;
      _isLoading = false;
    });
  }

  void _showBookDetails() {
    showDialog<void>(
      context: context,
      builder: (context) {
        final book = widget.book;

        return AlertDialog(
          title: Text(book.title),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                _BookDetailRow(label: 'Title', value: book.title),
                _BookDetailRow(label: 'Age group', value: book.ageGroup),
                _BookDetailRow(label: 'Language', value: book.language),
                _BookDetailRow(
                  label: 'Formats',
                  value: book.formats.join(', '),
                ),
                _BookDetailRow(label: 'Description', value: book.description),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Row(
          children: [
            const Icon(Icons.menu_book, color: Colors.blue, size: 36),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.book.title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${widget.book.language} - ${widget.book.formats.join(', ')}',
                    style: TextStyle(fontSize: 14, color: Colors.grey.shade700),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            SizedBox(
              width: 92,
              height: 42,
              child: ElevatedButton(
                onPressed: _isLoading
                    ? null
                    : _isReadyToOpen
                    ? _showBookDetails
                    : _getBook,
                child: _isLoading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.5,
                          color: Colors.white,
                        ),
                      )
                    : Text(_isReadyToOpen ? 'OPEN' : 'GET'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BookDetailRow extends StatelessWidget {
  const _BookDetailRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: RichText(
        text: TextSpan(
          style: DefaultTextStyle.of(context).style.copyWith(fontSize: 15),
          children: [
            TextSpan(
              text: '$label: ',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            TextSpan(text: value.isEmpty ? '-' : value),
          ],
        ),
      ),
    );
  }
}
