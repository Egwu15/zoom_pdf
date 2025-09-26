import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:zoompdf/controllers/pdf_controller.dart';

import 'ui/home/home.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => PdfProvider(),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pdf viewer',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const Home(),
    );
  }
}
