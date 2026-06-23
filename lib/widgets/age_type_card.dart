import 'package:flutter/material.dart';

class AgeTypeCard extends StatelessWidget {
  const AgeTypeCard({
    super.key,
    required this.ageLabel,
    required this.format,
    required this.imagePath,
    required this.onTap,
  });

  final String ageLabel;
  final String format;
  final String imagePath;
  final VoidCallback onTap;

  bool get _isPdf => format == 'PDF';

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    _isPdf ? Icons.picture_as_pdf : Icons.description,
                    color: _isPdf ? Colors.red : Colors.blue.shade700,
                    size: 28,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    format,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: _isPdf
                          ? Colors.red.shade700
                          : Colors.blue.shade800,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Expanded(
                child: Image.asset(
                  imagePath,
                  width: double.infinity,
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                ageLabel,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
