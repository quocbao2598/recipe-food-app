import 'package:freezed_annotation/freezed_annotation.dart';

part 'list_response.freezed.dart';
part 'list_response.g.dart';

/// Model response từ API cho danh sách tên (categories, areas, ingredients)
/// Sử dụng Freezed để tạo immutable data class với JSON serialization
@freezed
class ListResponse with _$ListResponse {
  const factory ListResponse({
    /// Danh sách items (tên categories, areas hoặc ingredients)
    @JsonKey(name: 'meals') List<ListItem>? meals,
  }) = _ListResponse;

  /// Tạo instance từ JSON response
  factory ListResponse.fromJson(Map<String, dynamic> json) =>
      _$ListResponseFromJson(json);
}

/// Item đại diện cho một tên trong danh sách (category, area hoặc ingredient)
@freezed
class ListItem with _$ListItem {
  const factory ListItem({
    /// Tên category (chỉ có giá trị khi lấy danh sách categories)
    @JsonKey(name: 'strCategory') String? category,
    /// Tên khu vực (chỉ có giá trị khi lấy danh sách areas)
    @JsonKey(name: 'strArea') String? area,
    /// Tên nguyên liệu (chỉ có giá trị khi lấy danh sách ingredients)
    @JsonKey(name: 'strIngredient') String? ingredient,
  }) = _ListItem;

  /// Tạo instance từ JSON
  factory ListItem.fromJson(Map<String, dynamic> json) => _$ListItemFromJson(json);
}
