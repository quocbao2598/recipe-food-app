// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:recipefood/core/di/api_module.dart' as _i688;
import 'package:recipefood/data/datasources/meal_api_service.dart' as _i55;
import 'package:recipefood/data/repositories/favorite_repository_impl.dart'
    as _i911;
import 'package:recipefood/data/repositories/meal_repository_impl.dart' as _i931;
import 'package:recipefood/domain/repositories/favorite_repository.dart'
    as _i625;
import 'package:recipefood/domain/repositories/meal_repository.dart' as _i140;
import 'package:recipefood/domain/usecases/get_categories.dart' as _i854;
import 'package:recipefood/domain/usecases/get_meal_details.dart' as _i1040;
import 'package:recipefood/domain/usecases/get_meals_by_category.dart' as _i898;
import 'package:recipefood/domain/usecases/get_random_meal.dart' as _i911;
import 'package:recipefood/domain/usecases/search_meals_by_first_letter.dart'
    as _i192;
import 'package:recipefood/domain/usecases/search_meals_by_name.dart' as _i208;
import 'package:recipefood/presentation/bloc/category/category_bloc.dart'
    as _i172;
import 'package:recipefood/presentation/bloc/favorites/favorites_bloc.dart'
    as _i294;
import 'package:recipefood/presentation/bloc/home/home_bloc.dart' as _i1058;
import 'package:recipefood/presentation/bloc/meal_detail/meal_detail_bloc.dart'
    as _i224;
import 'package:recipefood/presentation/bloc/search/search_bloc.dart' as _i522;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    final apiModule = _$ApiModule();
    gh.lazySingleton<_i361.Dio>(() => apiModule.dio);
    gh.lazySingleton<_i625.FavoriteRepository>(
        () => _i911.FavoriteRepositoryImpl());
    gh.lazySingleton<_i55.MealApiService>(
        () => apiModule.mealApiService(gh<_i361.Dio>()));
    gh.factory<_i294.FavoritesBloc>(
        () => _i294.FavoritesBloc(gh<_i625.FavoriteRepository>()));
    gh.lazySingleton<_i140.MealRepository>(
        () => _i931.MealRepositoryImpl(gh<_i55.MealApiService>()));
    gh.lazySingleton<_i854.GetCategories>(
        () => _i854.GetCategories(gh<_i140.MealRepository>()));
    gh.lazySingleton<_i898.GetMealsByCategory>(
        () => _i898.GetMealsByCategory(gh<_i140.MealRepository>()));
    gh.lazySingleton<_i1040.GetMealDetails>(
        () => _i1040.GetMealDetails(gh<_i140.MealRepository>()));
    gh.lazySingleton<_i911.GetRandomMeal>(
        () => _i911.GetRandomMeal(gh<_i140.MealRepository>()));
    gh.lazySingleton<_i208.SearchMealsByName>(
        () => _i208.SearchMealsByName(gh<_i140.MealRepository>()));
    gh.lazySingleton<_i192.SearchMealsByFirstLetter>(
        () => _i192.SearchMealsByFirstLetter(gh<_i140.MealRepository>()));
    gh.factory<_i1058.HomeBloc>(() => _i1058.HomeBloc(
          gh<_i911.GetRandomMeal>(),
          gh<_i854.GetCategories>(),
          gh<_i898.GetMealsByCategory>(),
        ));
    gh.factory<_i172.CategoryBloc>(
        () => _i172.CategoryBloc(gh<_i898.GetMealsByCategory>()));
    gh.factory<_i224.MealDetailBloc>(
        () => _i224.MealDetailBloc(gh<_i1040.GetMealDetails>()));
    gh.factory<_i522.SearchBloc>(() => _i522.SearchBloc(
          gh<_i208.SearchMealsByName>(),
          gh<_i192.SearchMealsByFirstLetter>(),
        ));
    return this;
  }
}

class _$ApiModule extends _i688.ApiModule {}
