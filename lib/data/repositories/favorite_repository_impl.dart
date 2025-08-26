import 'package:dartz/dartz.dart';
import 'package:hive/hive.dart';
import 'package:injectable/injectable.dart';

import '../../core/error/failures.dart';
import '../../core/utils/typedef.dart';
import '../../domain/entities/meal.dart';
import '../../domain/repositories/favorite_repository.dart';

/// Implementation của FavoriteRepository sử dụng Hive để lưu trữ local
/// Quản lý danh sách món ăn yêu thích của người dùng
@LazySingleton(as: FavoriteRepository)
class FavoriteRepositoryImpl implements FavoriteRepository {
  /// Tên box Hive để lưu trữ món ăn yêu thích
  static const String _boxName = 'favorite_meals';

  /// Thêm món ăn vào danh sách yêu thích
  /// Lưu trữ dưới dạng JSON trong Hive box
  @override
  Future<void> addToFavorites(Meal meal) async {
    final box = await Hive.openBox<Map>(_boxName);
    await box.put(meal.id, meal.toJson());
  }

  /// Lấy danh sách tất cả món ăn yêu thích
  /// Trả về Either với Left(Failure) nếu có lỗi, Right(List<Meal>) nếu thành công
  @override
  ResultFuture<List<Meal>> getFavoriteMeals() async {
    try {
      final box = await Hive.openBox<Map>(_boxName);
      final meals = box.values
          .map((json) => Meal.fromJson(Map<String, dynamic>.from(json)))
          .toList();
      return Right(meals);
    } catch (e) {
      return Left(AppFailure(message: e.toString()));
    }
  }

  /// Kiểm tra xem món ăn có trong danh sách yêu thích hay không
  /// Trả về true nếu món ăn đã được yêu thích, false nếu chưa
  @override
  Future<bool> isFavorite(String mealId) async {
    final box = await Hive.openBox<Map>(_boxName);
    return box.containsKey(mealId);
  }

  /// Xóa món ăn khỏi danh sách yêu thích
  /// Sử dụng mealId để xác định món ăn cần xóa
  @override
  Future<void> removeFromFavorites(String mealId) async {
    final box = await Hive.openBox<Map>(_boxName);
    await box.delete(mealId);
  }
}
