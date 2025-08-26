import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../core/utils/typedef.dart';
import '../repositories/meal_repository.dart';

/// Use case để lấy một món ăn ngẫu nhiên từ repository
/// Được sử dụng trong HomeBloc và để tạo featured/recent recipes
/// Kế thừa Equatable để so sánh objects dễ dàng hơn
@lazySingleton
class GetRandomMeal extends Equatable {
  const GetRandomMeal(this._repository);

  /// Repository để truy cập dữ liệu món ăn
  final MealRepository _repository;

  /// Gọi repository để lấy random meal
  /// Trả về ResultFuture<Meal> - Either<Failure, Meal>
  ResultFuture call() => _repository.getRandomMeal();

  @override
  List<Object> get props => [_repository];
}
