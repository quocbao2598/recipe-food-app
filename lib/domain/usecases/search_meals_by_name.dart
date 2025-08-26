import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../core/utils/typedef.dart';
import '../repositories/meal_repository.dart';

/// Use case để tìm kiếm món ăn theo tên từ repository
/// Được sử dụng trong SearchBloc để thực hiện tìm kiếm real-time
/// Kế thừa Equatable để so sánh objects dễ dàng hơn
@lazySingleton
class SearchMealsByName extends Equatable {
  const SearchMealsByName(this._repository);

  /// Repository để truy cập dữ liệu món ăn
  final MealRepository _repository;

  /// Gọi repository để tìm kiếm món ăn theo tên
  /// [name]: tên món ăn cần tìm kiếm
  /// Trả về ResultFuture<List<Meal>> - Either<Failure, List<Meal>>
  ResultFuture call(String name) => _repository.searchMealsByName(name);

  @override
  List<Object> get props => [_repository];
}
