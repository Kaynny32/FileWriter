import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:file_writer/models/theme_provider.dart';

class TextConteinerWidget extends StatelessWidget {
  final String fileContent;

  const TextConteinerWidget(
    {
      super.key,
      required this.fileContent,
    }
  );

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: SizedBox(
        width: double.infinity,        
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'File contents:',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: themeProvider.isDarkMode ? Colors.white70 : Colors.grey[700],
              ),
            ),

            SizedBox(height: 10),
            
            Container(
              width: double.infinity,
              height: 200,
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: themeProvider.isDarkMode ? Colors.black.withAlpha(100) : Colors.white,
                borderRadius: BorderRadius.circular(8),
              ),
              child: SingleChildScrollView(
                child: Text(
                  fileContent,
                  style: TextStyle(
                    fontSize: 14,
                    fontFamily: 'Monospace',
                    color: themeProvider.isDarkMode ? Colors.white : Colors.black87,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}