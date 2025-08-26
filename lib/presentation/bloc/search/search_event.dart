part of 'search_bloc.dart';

@freezed
class SearchEvent with _$SearchEvent {
  const factory SearchEvent.searchMeals(String query) = SearchMeals;
  const factory SearchEvent.searchByFirstLetter(String letter) = SearchByFirstLetter;
  const factory SearchEvent.getSuggestions(String query) = GetSuggestions;
  const factory SearchEvent.clearSearch() = ClearSearch;
}
