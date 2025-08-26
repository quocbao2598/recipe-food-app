import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../../core/error/failures.dart';
import '../../core/utils/typedef.dart';
import '../../domain/entities/category.dart';
import '../../domain/entities/meal.dart';
import '../../domain/repositories/meal_repository.dart';
import '../datasources/meal_api_service.dart';

/// Implementation của MealRepository sử dụng API service để lấy dữ liệu từ TheMealDB
/// Xử lý các lỗi network và server, trả về Either<Failure, Data>
@LazySingleton(as: MealRepository)
class MealRepositoryImpl implements MealRepository {
  const MealRepositoryImpl(this._apiService);

  /// API service để gọi các endpoints của TheMealDB
  final MealApiService _apiService;

  /// Lấy danh sách tất cả các danh mục món ăn từ API
  /// Xử lý lỗi network và server, trả về danh sách categories hoặc failure
  @override
  ResultFuture<List<Category>> getCategories() async {
    try {
      final response = await _apiService.getCategories();
      return Right(response.categories ?? []);
    } on DioException catch (e) {
      return Left(NetworkFailure(
        message: e.message ?? 'Network error occurred',
        code: e.response?.statusCode,
      ));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  /// Lấy chi tiết món ăn theo ID
  /// Kiểm tra response có chứa dữ liệu hay không trước khi trả về
  @override
  ResultFuture<Meal> getMealDetails(String id) async {
    try {
      final response = await _apiService.getMealDetails(id);
      if (response.meals != null && response.meals!.isNotEmpty) {
        return Right(response.meals!.first);
      }
      return const Left(ServerFailure(message: 'Meal not found'));
    } on DioException catch (e) {
      return Left(NetworkFailure(
        message: e.message ?? 'Network error occurred',
        code: e.response?.statusCode,
      ));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  /// Lấy danh sách món ăn theo danh mục
  /// Nếu category = null: lấy tất cả món ăn từ mọi danh mục
  /// Nếu có category: chỉ lấy món ăn từ danh mục đó
  @override
  ResultFuture<List<Meal>> getMealsByCategory(String? category) async {
    try {
      if (category == null) {
        // Trả về tất cả món ăn từ mọi danh mục
        final response = await _apiService.getCategories();
        final categories = response.categories ?? [];
        List<Meal> allMeals = [];
        
        for (final cat in categories) {
          try {
            final mealsResponse = await _apiService.getMealsByCategory(cat.name);
            allMeals.addAll(mealsResponse.meals ?? []);
          } catch (e) {
            // Tiếp tục với danh mục khác nếu một danh mục bị lỗi
            continue;
          }
        }
        return Right(allMeals);
      } else {
        final response = await _apiService.getMealsByCategory(category);
        return Right(response.meals ?? []);
      }
    } on DioException catch (e) {
      return Left(NetworkFailure(
        message: e.message ?? 'Network error occurred',
        code: e.response?.statusCode,
      ));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  ResultFuture<List<Meal>> getMealsByFirstLetter(String letter) async {
    try {
      final response = await _apiService.getMealsByFirstLetter(letter);
      return Right(response.meals ?? []);
    } on DioException catch (e) {
      return Left(NetworkFailure(
        message: e.message ?? 'Network error occurred',
        code: e.response?.statusCode,
      ));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  ResultFuture<List<Meal>> getMealsByArea(String area) async {
    try {
      final response = await _apiService.getMealsByArea(area);
      return Right(response.meals ?? []);
    } on DioException catch (e) {
      return Left(NetworkFailure(
        message: e.message ?? 'Network error occurred',
        code: e.response?.statusCode,
      ));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  ResultFuture<List<Meal>> getMealsByIngredient(String ingredient) async {
    try {
      final response = await _apiService.getMealsByIngredient(ingredient);
      return Right(response.meals ?? []);
    } on DioException catch (e) {
      return Left(NetworkFailure(
        message: e.message ?? 'Network error occurred',
        code: e.response?.statusCode,
      ));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  /// Lấy một món ăn ngẫu nhiên từ API
  /// Được sử dụng cho featured recipes và recent recipes section
  @override
  ResultFuture<Meal> getRandomMeal() async {
    try {
      final response = await _apiService.getRandomMeal();
      if (response.meals != null && response.meals!.isNotEmpty) {
        return Right(response.meals!.first);
      }
      return const Left(ServerFailure(message: 'No random meal found'));
    } on DioException catch (e) {
      return Left(NetworkFailure(
        message: e.message ?? 'Network error occurred',
        code: e.response?.statusCode,
      ));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  /// Tìm kiếm món ăn theo tên
  /// Được sử dụng trong search functionality
  @override
  ResultFuture<List<Meal>> searchMealsByName(String name) async {
    try {
      final response = await _apiService.searchMealsByName(name);
      return Right(response.meals ?? []);
    } on DioException catch (e) {
      return Left(NetworkFailure(
        message: e.message ?? 'Network error occurred',
        code: e.response?.statusCode,
      ));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  ResultFuture<List<Meal>> searchMealsByFirstLetter(String letter) async {
    try {
      final response = await _apiService.getMealsByFirstLetter(letter);
      return Right(response.meals ?? []);
    } on DioException catch (e) {
      return Left(NetworkFailure(
        message: e.message ?? 'Network error occurred',
        code: e.response?.statusCode,
      ));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }
}
