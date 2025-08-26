import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import '../../../domain/entities/meal.dart';
import '../../../domain/usecases/get_meal_details.dart';

part 'meal_detail_event.dart';
part 'meal_detail_state.dart';
part 'meal_detail_bloc.freezed.dart';

/// BLoC quản lý trạng thái cho màn hình chi tiết món ăn
/// Xử lý việc tải thông tin chi tiết của một món ăn cụ thể
@injectable
class MealDetailBloc extends Bloc<MealDetailEvent, MealDetailState> {
  /// Constructor khởi tạo MealDetailBloc với use case get meal details
  /// Đăng ký event handler cho LoadMealDetail event
  MealDetailBloc(this._getMealDetails) : super(const MealDetailState.initial()) {
    on<LoadMealDetail>(_onLoadMealDetail);
  }

  /// Use case để lấy thông tin chi tiết món ăn theo ID
  final GetMealDetails _getMealDetails;

  /// Xử lý sự kiện tải chi tiết món ăn theo ID
  /// Hiển thị loading state trong quá trình tải
  /// Cập nhật state với meal details hoặc error message
  Future<void> _onLoadMealDetail(
    LoadMealDetail event,
    Emitter<MealDetailState> emit,
  ) async {
    emit(const MealDetailState.loading());

    final result = await _getMealDetails(event.mealId);

    result.fold(
      (failure) => emit(MealDetailState.error(failure.message)),
      (meal) => emit(MealDetailState.loaded(meal)),
    );
  }
}
