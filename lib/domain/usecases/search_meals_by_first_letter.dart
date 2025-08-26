import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../core/utils/typedef.dart';
import '../repositories/meal_repository.dart';

@lazySingleton
class SearchMealsByFirstLetter extends Equatable {
  const SearchMealsByFirstLetter(this._repository);

  final MealRepository _repository;

  ResultFuture call(String letter) => _repository.searchMealsByFirstLetter(letter);

  @override
  List<Object> get props => [_repository];
}
