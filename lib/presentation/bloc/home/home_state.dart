part of 'home_bloc.dart';

@freezed
class HomeState with _$HomeState {
  const factory HomeState({
    @Default(false) bool isLoading,
    @Default(false) bool isCategoriesLoading,
    @Default(false) bool isMealsLoading,
    Meal? randomMeal,
    @Default([]) List<Category> categories,
    @Default([]) List<Meal> meals,
    Category? selectedCategory,
    String? error,
  }) = _HomeState;
}
