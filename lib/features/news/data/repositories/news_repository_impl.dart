import 'package:injectable/injectable.dart';
import 'package:urmat_hw_5_1/features/news/data/datasources/news_remote_data_source.dart';
import 'package:urmat_hw_5_1/features/news/domain/entities/news_article.dart';
import 'package:urmat_hw_5_1/features/news/domain/repositories/news_repository.dart';

@LazySingleton(as: NewsRepository)
class NewsRepositoryImpl implements NewsRepository {
  final NewsRemoteDataSource remoteDataSource;

  NewsRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<NewsArticle>> fetchArticles({String topic = ''}) {
    return remoteDataSource.fetchArticles(topic: topic);
  }
}
