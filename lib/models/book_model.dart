import 'package:cloud_firestore/cloud_firestore.dart';

class BookModel {
  const BookModel({
    required this.id,
    required this.title,
    required this.ageGroup,
    required this.language,
    required this.formats,
    required this.description,
  });

  final String id;
  final String title;
  final String ageGroup;
  final String language;
  final List<String> formats;
  final String description;

  factory BookModel.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> document,
  ) {
    final data = document.data() ?? <String, dynamic>{};

    return BookModel(
      id: document.id,
      title: data['title'] as String? ?? '',
      ageGroup: data['ageGroup'] as String? ?? '',
      language: data['language'] as String? ?? '',
      formats: List<String>.from(data['formats'] as List? ?? const []),
      description: data['description'] as String? ?? '',
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'title': title,
      'ageGroup': ageGroup,
      'language': language,
      'formats': formats,
      'description': description,
    };
  }
}
