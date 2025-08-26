import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../domain/entities/category.dart';
import '../../../domain/entities/meal.dart';
import '../../../domain/usecases/get_categories.dart';
import '../../../domain/usecases/get_random_meal.dart';
import '../../../domain/usecases/get_meals_by_category.dart';

part 'home_event.dart';
part 'home_state.dart';
part 'home_bloc.freezed.dart';

/// BLoC quản lý trạng thái cho màn hình Home
/// Xử lý việc tải món ăn ngẫu nhiên, danh mục và món ăn theo danh mục
@injectable
class HomeBloc extends Bloc<HomeEvent, HomeState> {
  /// Constructor khởi tạo HomeBloc với các use cases cần thiết
  /// Đăng ký các event handlers để xử lý các sự kiện từ UI
  HomeBloc(
    this._getRandomMeal,
    this._getCategories,
    this._getMealsByCategory,
  ) : super(const HomeState()) {
    on<LoadRandomMeal>(_onLoadRandomMeal);
    on<LoadCategories>(_onLoadCategories);
    on<LoadMealsByCategory>(_onLoadMealsByCategory);
    on<CategorySelected>(_onCategorySelected);
  }

  /// Use case để lấy món ăn ngẫu nhiên từ API
  final GetRandomMeal _getRandomMeal;
  /// Use case để lấy danh sách các danh mục món ăn
  final GetCategories _getCategories;
  /// Use case để lấy danh sách món ăn theo danh mục cụ thể
  final GetMealsByCategory _getMealsByCategory;

  /// Xử lý sự kiện tải món ăn ngẫu nhiên
  /// Cập nhật trạng thái loading và xử lý kết quả từ API
  /// Nếu thành công: cập nhật randomMeal trong state
  /// Nếu thất bại: cập nhật error message
  Future<void> _onLoadRandomMeal(
    LoadRandomMeal event,
    Emitter<HomeState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, error: null));

    final result = await _getRandomMeal();
    result.fold(
      (failure) => emit(state.copyWith(
        isLoading: false,
        error: failure.message,
      )),
      (meal) => emit(state.copyWith(
        isLoading: false,
        randomMeal: meal,
      )),
    );
  }

  /// Xử lý sự kiện tải danh sách các danh mục món ăn
  /// Hiển thị loading state riêng cho categories
  /// Cập nhật danh sách categories vào state khi tải thành công
  Future<void> _onLoadCategories(
    LoadCategories event,
    Emitter<HomeState> emit,
  ) async {
    emit(state.copyWith(isCategoriesLoading: true, error: null));

    final result = await _getCategories();
    result.fold(
      (failure) => emit(state.copyWith(
        isCategoriesLoading: false,
        error: failure.message,
      )),
      (categories) => emit(state.copyWith(
        isCategoriesLoading: false,
        categories: categories,
      )),
    );
  }

  /// Xử lý sự kiện tải danh sách món ăn theo danh mục được chọn
  /// Nhận tên danh mục từ event và gọi API để lấy món ăn
  /// Cập nhật danh sách meals trong state
  Future<void> _onLoadMealsByCategory(
    LoadMealsByCategory event,
    Emitter<HomeState> emit,
  ) async {
    emit(state.copyWith(isMealsLoading: true, error: null));

    final result = await _getMealsByCategory(event.categoryName);
    result.fold(
      (failure) => emit(state.copyWith(
        isMealsLoading: false,
        error: failure.message,
      )),
      (meals) => emit(state.copyWith(
        isMealsLoading: false,
        meals: meals,
      )),
    );
  }

  /// Xử lý sự kiện khi người dùng chọn một danh mục
  /// Cập nhật danh mục được chọn vào state
  /// Tự động trigger việc tải món ăn cho danh mục đó
  void _onCategorySelected(
    CategorySelected event,
    Emitter<HomeState> emit,
  ) {
    emit(state.copyWith(selectedCategory: event.category));
    // Tự động tải món ăn cho danh mục được chọn
    add(LoadMealsByCategory(event.category?.name));
  }
}
