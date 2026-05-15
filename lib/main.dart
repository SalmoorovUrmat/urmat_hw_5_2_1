import 'package:flutter/material.dart';
import 'package:urmat_hw_5_1/features/news/domain/repositories/news_repository.dart';
import 'package:urmat_hw_5_1/features/news/presentation/screens/news_list_screen.dart';
import 'package:urmat_hw_5_1/injection.dart';

void main() {
  configureDependencies();
  runApp(const BookApp());
}

class BookApp extends StatelessWidget {
  const BookApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'News App UI',
      theme: ThemeData(fontFamily: 'Georgia'),
      home: NewsListScreen(repository: getIt<NewsRepository>()),
    );
  }
}
