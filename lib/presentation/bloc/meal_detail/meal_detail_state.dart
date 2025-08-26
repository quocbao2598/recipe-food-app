part of 'meal_detail_bloc.dart';

@freezed
class MealDetailState with _$MealDetailState {
  const factory MealDetailState.initial() = MealDetailInitial;
  const factory MealDetailState.loading() = MealDetailLoading;
  const factory MealDetailState.loaded(Meal meal) = MealDetailLoaded;
  const factory MealDetailState.error(String message) = MealDetailError;
}
