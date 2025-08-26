import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/category.dart';

part 'category_response.freezed.dart';
part 'category_response.g.dart';

/// Model response từ API cho danh sách categories
/// Sử dụng Freezed để tạo immutable data class với JSON serialization
@freezed
class CategoryResponse with _$CategoryResponse {
  const factory CategoryResponse({
    /// Danh sách các categories với thông tin chi tiết (tên, mô tả, hình ảnh)
    @JsonKey(name: 'categories') List<Category>? categories,
  }) = _CategoryResponse;

  /// Tạo instance từ JSON response
  factory CategoryResponse.fromJson(Map<String, dynamic> json) =>
      _$CategoryResponseFromJson(json);
}
