import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../core/utils/typedef.dart';
import '../repositories/meal_repository.dart';

@lazySingleton
class GetMealsByCategory extends Equatable {
  const GetMealsByCategory(this._repository);

  final MealRepository _repository;

  ResultFuture call(String? category) => _repository.getMealsByCategory(category);

  @override
  List<Object> get props => [_repository];
}
