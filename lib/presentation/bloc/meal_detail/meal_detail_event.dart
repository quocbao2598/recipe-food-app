part of 'meal_detail_bloc.dart';

@freezed
class MealDetailEvent with _$MealDetailEvent {
  const factory MealDetailEvent.loadMealDetail(String mealId) = LoadMealDetail;
}
