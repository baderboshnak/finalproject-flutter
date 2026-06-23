import 'package:flutter/material.dart';

import '../widgets/age_type_card.dart';
import 'book_list_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const List<_AgeOption> _options = [
    _AgeOption(ageGroup: '0-4', format: 'Word'),
    _AgeOption(ageGroup: '0-4', format: 'PDF'),
    _AgeOption(ageGroup: '4-8', format: 'Word'),
    _AgeOption(ageGroup: '4-8', format: 'PDF'),
    _AgeOption(ageGroup: '8-12', format: 'Word'),
    _AgeOption(ageGroup: '8-12', format: 'PDF'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Children Books')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Choose your child's age:",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: GridView.builder(
                  itemCount: _options.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 0.95,
                  ),
                  itemBuilder: (context, index) {
                    final option = _options[index];

                    return AgeTypeCard(
                      ageLabel: 'Ages ${option.ageGroup}',
                      format: option.format,
                      imagePath: _imageForAge(option.ageGroup),
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => BookListPage(
                              ageGroup: option.ageGroup,
                              format: option.format,
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _imageForAge(String ageGroup) {
    switch (ageGroup) {
      case '0-4':
        return 'lib/assets/images/age_0_4.jpg';
      case '4-8':
        return 'lib/assets/images/age_4_8.jpg';
      case '8-12':
        return 'lib/assets/images/age_8_12.jpg';
      default:
        throw ArgumentError('Unsupported age group: $ageGroup');
    }
  }
}

class _AgeOption {
  const _AgeOption({required this.ageGroup, required this.format});

  final String ageGroup;
  final String format;
}
