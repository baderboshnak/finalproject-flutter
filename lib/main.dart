import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  Future<void> addTestBook() async {
    await FirebaseFirestore.instance.collection('books').add({
      'title': 'The Little Star',
      'ageGroup': '0-4',
      'fileType': 'pdf',
      'fileUrl': 'https://example.com/book1.pdf',
      'createdAt': Timestamp.now(),
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Firebase Test',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Firebase Firestore Test'),
        ),
        body: Center(
          child: ElevatedButton(
            onPressed: () async {
              try {
                await addTestBook();
                debugPrint('Book added successfully');
              } catch (e) {
                debugPrint('Error adding book: $e');
              }
            },
            child: const Text('Add Test Book'),
          ),
        ),
      ),
    );
  }
}