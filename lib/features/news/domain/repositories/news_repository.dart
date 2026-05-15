import 'package:urmat_hw_5_1/features/news/domain/entities/news_article.dart';

abstract class NewsRepository {
  Future<List<NewsArticle>> fetchArticles({String topic = ''});
}
