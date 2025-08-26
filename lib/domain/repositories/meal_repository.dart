import '../../core/utils/typedef.dart';
import '../entities/meal.dart';
import '../entities/category.dart';

/// Abstract repository interface cho việc truy xuất dữ liệu món ăn từ API
/// Định nghĩa các phương thức cần thiết để tương tác với TheMealDB API
abstract class MealRepository {
  /// Tìm kiếm món ăn theo tên
  ResultFuture<List<Meal>> searchMealsByName(String name);
  
  /// Lấy món ăn theo chữ cái đầu tiên
  ResultFuture<List<Meal>> getMealsByFirstLetter(String letter);
  
  /// Tìm kiếm món ăn theo chữ cái đầu tiên (duplicate method - cần xem xét)
  ResultFuture<List<Meal>> searchMealsByFirstLetter(String letter);
  
  /// Lấy chi tiết món ăn theo ID
  ResultFuture<Meal> getMealDetails(String id);
  
  /// Lấy món ăn ngẫu nhiên
  ResultFuture<Meal> getRandomMeal();
  
  /// Lấy danh sách tất cả categories
  ResultFuture<List<Category>> getCategories();
  
  /// Lấy danh sách món ăn theo category
  ResultFuture<List<Meal>> getMealsByCategory(String? category);
  
  /// Lấy danh sách món ăn theo khu vực
  ResultFuture<List<Meal>> getMealsByArea(String area);
  
  /// Lấy danh sách món ăn theo nguyên liệu
  ResultFuture<List<Meal>> getMealsByIngredient(String ingredient);
}
