import 'dart:io';
import 'package:flutter/material.dart';

class ResultImageView extends StatelessWidget {
  final String imagePath;

  const ResultImageView({super.key, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    debugPrint('ResultImageView: Resolving image path: $imagePath');
    final isNetwork = imagePath.startsWith('http');
    return isNetwork
        ? Image.network(
            imagePath,
            key: ValueKey(imagePath),
            fit: BoxFit.cover,
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return Container(
                color: const Color(0xFFF2F2F7),
                child: const Center(
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      Color(0xFF8D38FD),
                    ),
                  ),
                ),
              );
            },
            errorBuilder: (context, error, stackTrace) {
              debugPrint(
                'ResultImageView: Failed to load network image from path: $imagePath. Error: $error',
              );
              return Container(
                color: const Color(0xFFF2F2F7),
                child: const Center(
                  child: Icon(
                    Icons.broken_image_rounded,
                    color: Color(0xFFAEAEB2),
                    size: 40,
                  ),
                ),
              );
            },
          )
        : Image.file(
            File(imagePath),
            key: ValueKey(imagePath),
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                color: const Color(0xFFF2F2F7),
                child: const Center(
                  child: Icon(
                    Icons.broken_image_rounded,
                    color: Color(0xFFAEAEB2),
                    size: 40,
                  ),
                ),
              );
            },
          );
  }
}
