// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:http/http.dart' as _i519;
import 'package:injectable/injectable.dart' as _i526;
import 'package:urmat_hw_5_1/core/di/register_module.dart' as _i291;
import 'package:urmat_hw_5_1/features/news/data/datasources/news_remote_data_source.dart'
    as _i895;
import 'package:urmat_hw_5_1/features/news/data/repositories/news_repository_impl.dart'
    as _i955;
import 'package:urmat_hw_5_1/features/news/domain/repositories/news_repository.dart'
    as _i143;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    gh.lazySingleton<_i519.Client>(() => registerModule.httpClient);
    gh.lazySingleton<_i895.NewsRemoteDataSource>(
      () => _i895.NewsRemoteDataSourceImpl(client: gh<_i519.Client>()),
    );
    gh.lazySingleton<_i143.NewsRepository>(
      () => _i955.NewsRepositoryImpl(
        remoteDataSource: gh<_i895.NewsRemoteDataSource>(),
      ),
    );
    return this;
  }
}

class _$RegisterModule extends _i291.RegisterModule {}
