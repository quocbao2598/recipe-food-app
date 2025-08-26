import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import '../../../domain/entities/meal.dart';
import '../../../domain/usecases/search_meals_by_name.dart';
import '../../../domain/usecases/search_meals_by_first_letter.dart';

part 'search_event.dart';
part 'search_state.dart';
part 'search_bloc.freezed.dart';

/// BLoC quản lý trạng thái cho chức năng tìm kiếm món ăn
/// Xử lý tìm kiếm theo tên, gợi ý và xóa kết quả tìm kiếm
@injectable
class SearchBloc extends Bloc<SearchEvent, SearchState> {
  /// Constructor khởi tạo SearchBloc với các use cases tìm kiếm
  /// Đăng ký các event handlers cho search, suggestions và clear
  SearchBloc(this._searchMealsByName, this._searchMealsByFirstLetter) : super(const SearchState.initial()) {
    on<SearchMeals>(_onSearchMeals);
    on<GetSuggestions>(_onGetSuggestions);
    on<ClearSearch>(_onClearSearch);
  }

  /// Use case để tìm kiếm món ăn theo tên
  final SearchMealsByName _searchMealsByName;
  /// Use case để tìm kiếm món ăn theo chữ cái đầu
  final SearchMealsByFirstLetter _searchMealsByFirstLetter;

  /// Xử lý sự kiện tìm kiếm món ăn theo tên
  /// Kiểm tra query không rỗng, hiển thị loading và trả về kết quả
  Future<void> _onSearchMeals(
    SearchMeals event,
    Emitter<SearchState> emit,
  ) async {
    if (event.query.trim().isEmpty) {
      emit(const SearchState.initial());
      return;
    }

    emit(const SearchState.loading());

    final result = await _searchMealsByName(event.query);

    result.fold(
      (failure) => emit(SearchState.error(failure.message)),
      (meals) => emit(SearchState.loaded(meals)),
    );
  }

  /// Xử lý sự kiện lấy gợi ý tìm kiếm
  /// Nếu 1 ký tự: dùng API first letter, nhiều ký tự: dùng search by name
  /// Giới hạn 4 gợi ý, không hiển thị lỗi cho suggestions
  Future<void> _onGetSuggestions(
    GetSuggestions event,
    Emitter<SearchState> emit,
  ) async {
    if (event.query.trim().isEmpty) {
      emit(const SearchState.initial());
      return;
    }

    // Với 1 ký tự: dùng API first letter, nhiều ký tự: dùng search by name
    final result = event.query.length == 1 
        ? await _searchMealsByFirstLetter(event.query.toUpperCase())
        : await _searchMealsByName(event.query);
    
    result.fold(
      (failure) => emit(const SearchState.initial()), // Không hiển thị lỗi cho suggestions
      (meals) {
        final suggestions = meals
            .take(4) // Giới hạn 4 gợi ý
            .map((meal) => meal.name)
            .cast<String>()
            .toList();
        emit(SearchState.suggestionsLoaded(suggestions));
      },
    );
  }

  /// Xử lý sự kiện xóa kết quả tìm kiếm
  /// Đưa state về trạng thái ban đầu
  void _onClearSearch(
    ClearSearch event,
    Emitter<SearchState> emit,
  ) {
    emit(const SearchState.initial());
  }
}
