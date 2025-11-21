import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:file_writer/models/theme_provider.dart';

class HeaderAndCounterWidgets extends StatelessWidget {
  final int counter;

  const HeaderAndCounterWidgets(
    {
      super.key,
      required this.counter
    }
  );

  @override
  Widget build(BuildContext context) {

    final themeProvider = Provider.of<ThemeProvider>(context);

    return Padding(
      padding: const EdgeInsets.only(top: 30),
      child: Column(
        children: [
          Text(
            'File Writer Demo', 
            style: TextStyle(
              color: themeProvider.isDarkMode ? Colors.white : Colors.black.withAlpha(150),
              fontWeight: FontWeight.bold,
              fontSize: 22,
            ),
          ),

          SizedBox(height: 10),

          SizedBox(
            child: Text(
              'Counter: $counter',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: themeProvider.isDarkMode ? Colors.white : Colors.black.withAlpha(150),
              ),
            ),
          ),
        ],
      ),
    );
  }
}