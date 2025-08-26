import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../core/utils/typedef.dart';
import '../repositories/meal_repository.dart';

/// Use case để lấy danh sách tất cả các danh mục món ăn từ repository
/// Được sử dụng trong HomeBloc để hiển thị categories section
/// Kế thừa Equatable để so sánh objects dễ dàng hơn
@lazySingleton
class GetCategories extends Equatable {
  const GetCategories(this._repository);

  /// Repository để truy cập dữ liệu món ăn
  final MealRepository _repository;

  /// Gọi repository để lấy danh sách categories
  /// Trả về ResultFuture<List<Category>> - Either<Failure, List<Category>>
  ResultFuture call() => _repository.getCategories();

  @override
  List<Object> get props => [_repository];
}
