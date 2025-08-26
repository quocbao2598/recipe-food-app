import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../../data/datasources/meal_api_service.dart';

@module
abstract class ApiModule {
  @lazySingleton
  Dio get dio {
    final dio = Dio();
    dio.interceptors.add(LogInterceptor(
      requestBody: true,
      responseBody: true,
      requestHeader: true,
      responseHeader: true,
    ));
    return dio;
  }

  @lazySingleton
  MealApiService mealApiService(Dio dio) => MealApiService(dio);
}
