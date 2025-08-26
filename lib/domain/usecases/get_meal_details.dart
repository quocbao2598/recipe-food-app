import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../core/utils/typedef.dart';
import '../repositories/meal_repository.dart';

@lazySingleton
class GetMealDetails extends Equatable {
  const GetMealDetails(this._repository);

  final MealRepository _repository;

  ResultFuture call(String mealId) => _repository.getMealDetails(mealId);

  @override
  List<Object> get props => [_repository];
}
