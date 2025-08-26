import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/meal.dart';

part 'meal_response.freezed.dart';
part 'meal_response.g.dart';

/// Model response từ API cho danh sách món ăn
/// Sử dụng Freezed để tạo immutable data class với JSON serialization
@freezed
class MealResponse with _$MealResponse {
  const factory MealResponse({
    /// Danh sách các món ăn trả về từ API (có thể null nếu không tìm thấy)
    @JsonKey(name: 'meals') List<Meal>? meals,
  }) = _MealResponse;

  /// Tạo instance từ JSON response
  factory MealResponse.fromJson(Map<String, dynamic> json) =>
      _$MealResponseFromJson(json);
}
