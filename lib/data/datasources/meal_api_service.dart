import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../models/meal_response.dart';
import '../models/category_response.dart';
import '../models/list_response.dart';

part 'meal_api_service.g.dart';

/// Service API để giao tiếp với TheMealDB API
/// Sử dụng Retrofit và Dio để thực hiện các HTTP requests
@RestApi(baseUrl: 'https://www.themealdb.com/api/json/v1/1/')
abstract class MealApiService {
  factory MealApiService(Dio dio, {String baseUrl}) = _MealApiService;

  /// Tìm kiếm món ăn theo tên
  @GET('search.php')
  Future<MealResponse> searchMealsByName(@Query('s') String name);

  /// Lấy món ăn theo chữ cái đầu tiên
  @GET('search.php')
  Future<MealResponse> getMealsByFirstLetter(@Query('f') String letter);

  /// Lấy chi tiết món ăn theo ID
  @GET('lookup.php')
  Future<MealResponse> getMealDetails(@Query('i') String id);

  /// Lấy món ăn ngẫu nhiên
  @GET('random.php')
  Future<MealResponse> getRandomMeal();

  /// Lấy danh sách tất cả categories với thông tin chi tiết
  @GET('categories.php')
  Future<CategoryResponse> getCategories();

  /// Lấy danh sách tên các categories
  @GET('list.php?c=list')
  Future<ListResponse> getAllCategories();

  /// Lấy danh sách tên các khu vực
  @GET('list.php?a=list')
  Future<ListResponse> getAllAreas();

  /// Lấy danh sách tên các nguyên liệu
  @GET('list.php?i=list')
  Future<ListResponse> getAllIngredients();

  /// Lọc món ăn theo category
  @GET('filter.php')
  Future<MealResponse> getMealsByCategory(@Query('c') String category);

  /// Lọc món ăn theo khu vực
  @GET('filter.php')
  Future<MealResponse> getMealsByArea(@Query('a') String area);

  /// Lọc món ăn theo nguyên liệu
  @GET('filter.php')
  Future<MealResponse> getMealsByIngredient(@Query('i') String ingredient);
}
