import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/book_model.dart';

class BookService {
  BookService({FirebaseFirestore? firestore})
    : _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _firestore;

  Stream<List<BookModel>> getBooks({
    required String ageGroup,
    required String format,
  }) {
    return _firestore
        .collection('books')
        .where('ageGroup', isEqualTo: ageGroup)
        .where('formats', arrayContains: format)
        .snapshots()
        .map((snapshot) {
          final books = snapshot.docs.map(BookModel.fromFirestore).toList();
          books.sort(
            (first, second) =>
                first.title.toLowerCase().compareTo(second.title.toLowerCase()),
          );

          return books;
        });
  }

  Future<void> addBook(BookModel book) {
    return _firestore.collection('books').add(book.toFirestore());
  }
}
