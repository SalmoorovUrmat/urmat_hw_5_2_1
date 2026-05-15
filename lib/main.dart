import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:urmat_hw_5_1/features/news/data/datasources/news_remote_data_source.dart';
import 'package:urmat_hw_5_1/features/news/data/repositories/news_repository_impl.dart';
import 'package:urmat_hw_5_1/features/news/presentation/screens/news_list_screen.dart';

void main() {
  runApp(const BookApp());
}

class BookApp extends StatelessWidget {
  const BookApp({super.key});
  @override
  Widget build(BuildContext context) {
    final newsRepository = NewsRepositoryImpl(
      remoteDataSource: NewsRemoteDataSourceImpl(client: http.Client()),
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'News App UI',
      theme: ThemeData(fontFamily: 'Georgia'),
      home: NewsListScreen(repository: newsRepository),
    );
  }
}
