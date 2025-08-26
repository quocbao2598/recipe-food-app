part of 'home_bloc.dart';

@freezed
class HomeEvent with _$HomeEvent {
  const factory HomeEvent.loadRandomMeal() = LoadRandomMeal;
  const factory HomeEvent.loadCategories() = LoadCategories;
  const factory HomeEvent.loadMealsByCategory(String? categoryName) = LoadMealsByCategory;
  const factory HomeEvent.categorySelected(Category? category) = CategorySelected;
}
