part of 'favorites_bloc.dart';

@freezed
class FavoritesEvent with _$FavoritesEvent {
  const factory FavoritesEvent.loadFavorites() = LoadFavorites;
  const factory FavoritesEvent.addToFavorites(Meal meal) = AddToFavorites;
  const factory FavoritesEvent.removeFromFavorites(String mealId) = RemoveFromFavorites;
  const factory FavoritesEvent.toggleFavorite(Meal meal) = ToggleFavorite;
}
