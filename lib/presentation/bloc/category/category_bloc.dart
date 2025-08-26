import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import '../../../domain/entities/meal.dart';
import '../../../domain/usecases/get_meals_by_category.dart';

part 'category_event.dart';
part 'category_state.dart';
part 'category_bloc.freezed.dart';

/// BLoC quản lý trạng thái cho màn hình danh mục
/// Xử lý việc tải danh sách món ăn theo danh mục được chọn
@injectable
class CategoryBloc extends Bloc<CategoryEvent, CategoryState> {
  /// Constructor khởi tạo CategoryBloc với use case get meals by category
  /// Đăng ký event handler cho LoadMealsByCategory event
  CategoryBloc(this._getMealsByCategory) : super(const CategoryState.initial()) {
    on<LoadMealsByCategory>(_onLoadMealsByCategory);
  }

  /// Use case để lấy danh sách món ăn theo tên danh mục
  final GetMealsByCategory _getMealsByCategory;

  /// Xử lý sự kiện tải danh sách món ăn theo danh mục
  /// Hiển thị loading state trong quá trình tải
  /// Cập nhật state với danh sách meals hoặc error message
  Future<void> _onLoadMealsByCategory(
    LoadMealsByCategory event,
    Emitter<CategoryState> emit,
  ) async {
    emit(const CategoryState.loading());

    final result = await _getMealsByCategory(event.categoryName);

    result.fold(
      (failure) => emit(CategoryState.error(failure.message)),
      (meals) => emit(CategoryState.loaded(meals, event.categoryName)),
    );
  }
}
