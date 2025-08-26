import '../entities/meal.dart';
import '../../core/utils/typedef.dart';

/// Abstract repository interface cho việc quản lý món ăn yêu thích
/// Định nghĩa các phương thức cần thiết để thao tác với danh sách favorites
abstract class FavoriteRepository {
  /// Lấy danh sách tất cả món ăn yêu thích
  ResultFuture<List<Meal>> getFavoriteMeals();
  
  /// Thêm món ăn vào danh sách yêu thích
  Future<void> addToFavorites(Meal meal);
  
  /// Xóa món ăn khỏi danh sách yêu thích theo ID
  Future<void> removeFromFavorites(String mealId);
  
  /// Kiểm tra xem món ăn có được yêu thích hay không
  Future<bool> isFavorite(String mealId);
}
