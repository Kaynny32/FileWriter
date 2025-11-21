import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:file_writer/models/theme_provider.dart';
import 'package:file_writer/pages/loading_page.dart';
import 'package:file_writer/pages/main_page.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => ThemeProvider(),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData.light(),
          darkTheme: ThemeData.dark(),
          themeMode: themeProvider.themeMode,
          initialRoute: '/loading',
          routes: {
            '/loading': (context) => LoadingPage(),
            '/main': (context) => MainPage(),
          },
        );
      },
    );
  }
}