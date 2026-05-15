import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:injectable/injectable.dart';
import 'package:urmat_hw_5_1/features/news/data/models/news_article_model.dart';

abstract class NewsRemoteDataSource {
  Future<List<NewsArticleModel>> fetchArticles({String topic = ''});
}

@LazySingleton(as: NewsRemoteDataSource)
class NewsRemoteDataSourceImpl implements NewsRemoteDataSource {
  static const String _articlesUrl = 'https://newsapi.org/v2/everything';
  static const String _apiKey = '6542147a2ed14a5f9db8d2d84ddeaac8';

  final http.Client client;

  NewsRemoteDataSourceImpl({required this.client});

  @override
  Future<List<NewsArticleModel>> fetchArticles({String topic = ''}) async {
    final searchTopic = topic.trim().isEmpty ? 'world' : topic.trim();
    final uri = Uri.parse(_articlesUrl).replace(
      queryParameters: {
        'q': searchTopic,
        'pageSize': '10',
        'sortBy': 'publishedAt',
      },
    );

    final response = await client.get(uri, headers: {'X-Api-Key': _apiKey});

    if (response.statusCode != 200) {
      throw Exception('Backend request failed: ${response.statusCode}');
    }

    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final articles = data['articles'] as List<dynamic>? ?? [];

    return articles
        .whereType<Map<String, dynamic>>()
        .map(NewsArticleModel.fromJson)
        .toList();
  }
}
