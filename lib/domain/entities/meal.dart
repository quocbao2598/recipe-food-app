import 'package:freezed_annotation/freezed_annotation.dart';

part 'meal.freezed.dart';
part 'meal.g.dart';

@freezed
class Meal with _$Meal {
  const factory Meal({
    @JsonKey(name: 'idMeal') required String id,
    @JsonKey(name: 'strMeal') required String name,
    @JsonKey(name: 'strDrinkAlternate') String? drinkAlternate,
    @JsonKey(name: 'strCategory') String? category,
    @JsonKey(name: 'strArea') String? area,
    @JsonKey(name: 'strInstructions') String? instructions,
    @JsonKey(name: 'strMealThumb') String? thumbnail,
    @JsonKey(name: 'strTags') String? tags,
    @JsonKey(name: 'strYoutube') String? youtube,
    @JsonKey(name: 'strIngredient1') String? ingredient1,
    @JsonKey(name: 'strIngredient2') String? ingredient2,
    @JsonKey(name: 'strIngredient3') String? ingredient3,
    @JsonKey(name: 'strIngredient4') String? ingredient4,
    @JsonKey(name: 'strIngredient5') String? ingredient5,
    @JsonKey(name: 'strIngredient6') String? ingredient6,
    @JsonKey(name: 'strIngredient7') String? ingredient7,
    @JsonKey(name: 'strIngredient8') String? ingredient8,
    @JsonKey(name: 'strIngredient9') String? ingredient9,
    @JsonKey(name: 'strIngredient10') String? ingredient10,
    @JsonKey(name: 'strIngredient11') String? ingredient11,
    @JsonKey(name: 'strIngredient12') String? ingredient12,
    @JsonKey(name: 'strIngredient13') String? ingredient13,
    @JsonKey(name: 'strIngredient14') String? ingredient14,
    @JsonKey(name: 'strIngredient15') String? ingredient15,
    @JsonKey(name: 'strIngredient16') String? ingredient16,
    @JsonKey(name: 'strIngredient17') String? ingredient17,
    @JsonKey(name: 'strIngredient18') String? ingredient18,
    @JsonKey(name: 'strIngredient19') String? ingredient19,
    @JsonKey(name: 'strIngredient20') String? ingredient20,
    @JsonKey(name: 'strMeasure1') String? measure1,
    @JsonKey(name: 'strMeasure2') String? measure2,
    @JsonKey(name: 'strMeasure3') String? measure3,
    @JsonKey(name: 'strMeasure4') String? measure4,
    @JsonKey(name: 'strMeasure5') String? measure5,
    @JsonKey(name: 'strMeasure6') String? measure6,
    @JsonKey(name: 'strMeasure7') String? measure7,
    @JsonKey(name: 'strMeasure8') String? measure8,
    @JsonKey(name: 'strMeasure9') String? measure9,
    @JsonKey(name: 'strMeasure10') String? measure10,
    @JsonKey(name: 'strMeasure11') String? measure11,
    @JsonKey(name: 'strMeasure12') String? measure12,
    @JsonKey(name: 'strMeasure13') String? measure13,
    @JsonKey(name: 'strMeasure14') String? measure14,
    @JsonKey(name: 'strMeasure15') String? measure15,
    @JsonKey(name: 'strMeasure16') String? measure16,
    @JsonKey(name: 'strMeasure17') String? measure17,
    @JsonKey(name: 'strMeasure18') String? measure18,
    @JsonKey(name: 'strMeasure19') String? measure19,
    @JsonKey(name: 'strMeasure20') String? measure20,
    @JsonKey(name: 'strSource') String? source,
    @JsonKey(name: 'strImageSource') String? imageSource,
    @JsonKey(name: 'strCreativeCommonsConfirmed') String? creativeCommonsConfirmed,
    @JsonKey(name: 'dateModified') String? dateModified,
  }) = _Meal;

  factory Meal.fromJson(Map<String, dynamic> json) => _$MealFromJson(json);
}

extension MealExtension on Meal {
  List<String> get ingredients {
    final List<String> ingredients = [];
    final List<String?> rawIngredients = [
      ingredient1, ingredient2, ingredient3, ingredient4, ingredient5,
      ingredient6, ingredient7, ingredient8, ingredient9, ingredient10,
      ingredient11, ingredient12, ingredient13, ingredient14, ingredient15,
      ingredient16, ingredient17, ingredient18, ingredient19, ingredient20,
    ];
    
    for (final ingredient in rawIngredients) {
      if (ingredient != null && ingredient.trim().isNotEmpty) {
        ingredients.add(ingredient.trim());
      }
    }
    
    return ingredients;
  }

  List<String> get measures {
    final List<String> measures = [];
    final List<String?> rawMeasures = [
      measure1, measure2, measure3, measure4, measure5,
      measure6, measure7, measure8, measure9, measure10,
      measure11, measure12, measure13, measure14, measure15,
      measure16, measure17, measure18, measure19, measure20,
    ];
    
    for (final measure in rawMeasures) {
      if (measure != null && measure.trim().isNotEmpty) {
        measures.add(measure.trim());
      }
    }
    
    return measures;
  }

  List<MapEntry<String, String>> get ingredientsWithMeasures {
    final ingredients = this.ingredients;
    final measures = this.measures;
    final List<MapEntry<String, String>> result = [];
    
    for (int i = 0; i < ingredients.length; i++) {
      final measure = i < measures.length ? measures[i] : '';
      result.add(MapEntry(ingredients[i], measure));
    }
    
    return result;
  }
}
