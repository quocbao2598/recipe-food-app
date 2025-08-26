import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import '../../../domain/entities/meal.dart';
import '../../../domain/repositories/favorite_repository.dart';

part 'favorites_event.dart';
part 'favorites_state.dart';
part 'favorites_bloc.freezed.dart';

/// BLoC quản lý trạng thái danh sách món ăn yêu thích
/// Xử lý việc thêm, xóa và toggle trạng thái yêu thích của món ăn
@injectable
class FavoritesBloc extends Bloc<FavoritesEvent, FavoritesState> {
  /// Constructor khởi tạo FavoritesBloc với repository để lưu trữ favorites
  /// Đăng ký các event handlers cho các thao tác với favorites
  FavoritesBloc(this._favoriteRepository) : super(const FavoritesState.initial()) {
    on<LoadFavorites>(_onLoadFavorites);
    on<AddToFavorites>(_onAddToFavorites);
    on<RemoveFromFavorites>(_onRemoveFromFavorites);
    on<ToggleFavorite>(_onToggleFavorite);
  }

  /// Repository để quản lý việc lưu trữ và truy xuất món ăn yêu thích từ local storage
  final FavoriteRepository _favoriteRepository;

  /// Xử lý sự kiện tải danh sách món ăn yêu thích từ local storage
  /// Hiển thị loading state trong quá trình tải
  /// Cập nhật state với danh sách favorites hoặc error message
  Future<void> _onLoadFavorites(
    LoadFavorites event,
    Emitter<FavoritesState> emit,
  ) async {
    emit(const FavoritesState.loading());

    final result = await _favoriteRepository.getFavoriteMeals();

    result.fold(
      (failure) => emit(FavoritesState.error(failure.message)),
      (meals) => emit(FavoritesState.loaded(meals)),
    );
  }

  /// Xử lý sự kiện thêm món ăn vào danh sách yêu thích
  /// Lưu món ăn vào local storage và reload danh sách favorites
  Future<void> _onAddToFavorites(
    AddToFavorites event,
    Emitter<FavoritesState> emit,
  ) async {
    await _favoriteRepository.addToFavorites(event.meal);
    add(const LoadFavorites());
  }

  /// Xử lý sự kiện xóa món ăn khỏi danh sách yêu thích
  /// Xóa món ăn từ local storage theo ID và reload danh sách favorites
  Future<void> _onRemoveFromFavorites(
    RemoveFromFavorites event,
    Emitter<FavoritesState> emit,
  ) async {
    await _favoriteRepository.removeFromFavorites(event.mealId);
    add(const LoadFavorites());
  }

  /// Xử lý sự kiện toggle trạng thái yêu thích của món ăn
  /// Kiểm tra trạng thái hiện tại: nếu đã yêu thích thì xóa, chưa thì thêm vào
  /// Được sử dụng khi người dùng tap vào icon trái tim
  Future<void> _onToggleFavorite(
    ToggleFavorite event,
    Emitter<FavoritesState> emit,
  ) async {
    final isFavorite = await _favoriteRepository.isFavorite(event.meal.id);
    
    if (isFavorite) {
      await _favoriteRepository.removeFromFavorites(event.meal.id);
    } else {
      await _favoriteRepository.addToFavorites(event.meal);
    }
    
    add(const LoadFavorites());
  }
}
