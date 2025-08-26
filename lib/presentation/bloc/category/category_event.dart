part of 'category_bloc.dart';

@freezed
class CategoryEvent with _$CategoryEvent {
  const factory CategoryEvent.loadMealsByCategory(String categoryName) = LoadMealsByCategory;
}
