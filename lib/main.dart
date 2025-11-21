import 'package:file_writer/pages/loading_page.dart';
import 'package:file_writer/pages/main_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
      initialRoute: '/loading',
      routes: {
        '/loading': (cpntext)=> LoadingPage(),
        '/main': (cpntext)=> MainPage(),
      },
    )
  );
}