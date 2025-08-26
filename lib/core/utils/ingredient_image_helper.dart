class IngredientImageHelper {
  static const String _baseUrl = 'https://www.themealdb.com/images/ingredients';
  
  /// Get ingredient thumbnail URL
  /// Format: www.themealdb.com/images/ingredients/lime.png
  static String getIngredientImageUrl(String ingredientName, {String size = ''}) {
    if (ingredientName.isEmpty) return '';
    
    // Convert ingredient name to URL format (lowercase, spaces to underscores)
    final formattedName = ingredientName.toLowerCase().replaceAll(' ', '_');
    
    // Add size suffix if specified
    final sizeSuffix = size.isNotEmpty ? '-$size' : '';
    
    return '$_baseUrl/$formattedName$sizeSuffix.png';
  }
  
  /// Get small ingredient image
  static String getSmallIngredientImage(String ingredientName) {
    return getIngredientImageUrl(ingredientName, size: 'small');
  }
  
  /// Get medium ingredient image
  static String getMediumIngredientImage(String ingredientName) {
    return getIngredientImageUrl(ingredientName, size: 'medium');
  }
  
  /// Get large ingredient image
  static String getLargeIngredientImage(String ingredientName) {
    return getIngredientImageUrl(ingredientName, size: 'large');
  }
}
