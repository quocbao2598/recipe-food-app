import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../bloc/meal_detail/meal_detail_bloc.dart';
import '../../bloc/favorites/favorites_bloc.dart';
import '../../../domain/entities/meal.dart';
import '../../../core/utils/ingredient_image_helper.dart';

/// Màn hình chi tiết món ăn hiển thị thông tin đầy đủ về một món ăn
/// Bao gồm hình ảnh, thông tin cơ bản, nguyên liệu và hướng dẫn chế biến
class MealDetailPage extends StatefulWidget {
  /// ID của món ăn cần hiển thị chi tiết
  final String mealId;

  const MealDetailPage({
    super.key,
    required this.mealId,
  });

  @override
  State<MealDetailPage> createState() => _MealDetailPageState();
}

class _MealDetailPageState extends State<MealDetailPage> with TickerProviderStateMixin {
  /// Controller để quản lý việc chuyển đổi giữa tab Nguyên liệu và Chế biến
  late TabController _tabController;
  /// Biến theo dõi tab hiện tại (true: Nguyên liệu, false: Chế biến)
  bool _isIngredientTab = true;
  /// Trạng thái yêu thích của món ăn hiện tại
  bool _isFavorite = false;

  /// Khởi tạo state và tải dữ liệu món ăn
  /// Thiết lập TabController và listener, sau đó gọi BLoC để tải dữ liệu
  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(() {
      setState(() {
        _isIngredientTab = _tabController.index == 0;
      });
    });
    
    // Tải dữ liệu chi tiết món ăn
    context.read<MealDetailBloc>().add(
      MealDetailEvent.loadMealDetail(widget.mealId),
    );
    
    // Tải danh sách món ăn yêu thích
    context.read<FavoritesBloc>().add(const FavoritesEvent.loadFavorites());
  }

  /// Giải phóng TabController khi widget bị hủy
  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  /// Xây dựng UI chính của màn hình chi tiết món ăn
  /// Sử dụng BlocBuilder để lắng nghe MealDetailState và hiển thị UI tương ứng
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: BlocBuilder<MealDetailBloc, MealDetailState>(
        builder: (context, state) {
          return state.when(
            initial: () => const Center(child: CircularProgressIndicator()),
            loading: () => const Center(child: CircularProgressIndicator()),
            loaded: (meal) => Stack(
              children: [
                SingleChildScrollView(
                  child: Column(
                    children: [
                      _buildHeroSection(meal),
                      _buildRecipeCardsSection(),
                      _buildRecipeInfoSection(meal),
                      _buildTabSection(meal),
                    ],
                  ),
                ),
                // Header cố định với gradient overlay
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    padding: const EdgeInsets.only(top: 40, left: 16, right: 16, bottom: 16),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withOpacity(0.6),
                          Colors.transparent,
                        ],
                      ),
                    ),
                    child: GestureDetector(
                      onTap: () => context.go('/'),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.arrow_back_ios,
                            color: Colors.white,
                            size: 20,
                          ),
                          const SizedBox(width: 16),
                          const Text(
                            'Chi tiết',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            error: (message) => Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Lỗi: $message'),
                  ElevatedButton(
                    onPressed: () {
                      context.read<MealDetailBloc>().add(
                        MealDetailEvent.loadMealDetail(widget.mealId),
                      );
                    },
                    child: const Text('Thử lại'),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  /// Xây dựng section hero với hình ảnh món ăn làm background
  /// Hiển thị hình ảnh món ăn với gradient overlay và xử lý lỗi load ảnh
  Widget _buildHeroSection(Meal meal) {
    return Container(
      height: 300,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFB91C1C), Color(0xFF7F1D1D)],
        ),
      ),
      child: Stack(
        children: [
          // Hình ảnh món ăn làm background
          Positioned.fill(
            child: Image.network(
              meal.thumbnail ?? '',
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.1),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  /// Xây dựng section hiển thị các card công thức liên quan
  /// Hiển thị danh sách ngang các hình ảnh công thức với placeholder
  Widget _buildRecipeCardsSection() {
    return BlocBuilder<MealDetailBloc, MealDetailState>(
      builder: (context, state) {
        return state.when(
          initial: () => Container(height: 120),
          loading: () => Container(height: 120),
          loaded: (meal) => Container(
            height: 120,
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: 5,
              itemBuilder: (context, index) {
                return Container(
                  width: 80,
                  margin: EdgeInsets.only(right: index < 4 ? 12 : 0),
                  decoration: BoxDecoration(
                    color: const Color(0xFFcaa700),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Container(
                    margin: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: Image.asset(
                        'assets/images/image.png',
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: double.infinity,
                        errorBuilder: (context, error, stackTrace) => Container(
                          color: const Color(0xFF2D2D2D),
                          child: const Icon(
                            Icons.restaurant,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          error: (message) => Container(height: 120),
        );
      },
    );
  }

  /// Xây dựng section thông tin món ăn bao gồm tên, mô tả, rating và tác giả
  /// Hiển thị tên món ăn, nút yêu thích, mô tả ngắn, rating và thông tin tác giả
  Widget _buildRecipeInfoSection(Meal meal) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Tên món ăn và nút yêu thích
          Row(
            children: [
              Expanded(
                child: Text(
                  meal.name ?? 'Món ăn không rõ tên',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF2D2D2D),
                  ),
                ),
              ),
              BlocBuilder<FavoritesBloc, FavoritesState>(
                builder: (context, favoritesState) {
                  bool isFavorite = false;
                  favoritesState.whenOrNull(
                    loaded: (favoriteMeals) {
                      isFavorite = favoriteMeals.any((favMeal) => favMeal.id == meal.id);
                    },
                  );
                  
                  return GestureDetector(
                    onTap: () {
                      context.read<FavoritesBloc>().add(
                        FavoritesEvent.toggleFavorite(meal),
                      );
                    },
                    child: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Icon(
                        isFavorite ? Icons.favorite : Icons.favorite_outline,
                        color: isFavorite ? const Color(0xFFFF3B30) : const Color(0xFF8E8E93),
                        size: 16,
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
          const SizedBox(height: 8),
          
          Text(
            meal.instructions?.split('.').first ?? 'Không có mô tả',
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xFF2D2D2D),
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 12),
          
          // Đánh giá và reviews
          Row(
            children: [
              const Icon(
                Icons.star,
                color: Color(0xFFB8860B),
                size: 16,
              ),
              const SizedBox(width: 4),
              const Text(
                '4.2',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF3C3C43),
                ),
              ),
              const SizedBox(width: 8),
              const Text(
                '120 đánh giá',
                style: TextStyle(
                  fontSize: 14,
                  color: Color(0xFF2D2D2D),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          
          // Thông tin tác giả
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: const Color(0xFFB8860B),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(
                  Icons.favorite,
                  color: Colors.white,
                  size: 16,
                ),
              ),
              const SizedBox(width: 8),
              const Text(
                'Đinh Trọng Phúc',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFFB8860B),
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 24),
          const Divider(color: Color(0xFFE0E0E0)),
        ],
      ),
    );
  }

  /// Xây dựng section tab chuyển đổi giữa Nguyên liệu và Chế biến
  /// Hiển thị 2 tab buttons và nội dung tương ứng với tab được chọn
  Widget _buildTabSection(Meal meal) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          // Các nút tab
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    _tabController.animateTo(0);
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: _isIngredientTab ? const Color(0xFFcaa700) : const Color(0xFFF5F5DC),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      'Nguyên liệu',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: _isIngredientTab ? Colors.white : const Color(0xFFcaa700),
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    _tabController.animateTo(1);
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: !_isIngredientTab ? const Color(0xFFB8860B) : const Color(0xFFF5F5DC),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      'Chế biến',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: !_isIngredientTab ? Colors.white : const Color(0xFFB8860B),
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          
          // Nội dung tab
          _isIngredientTab ? _buildIngredientsContent(meal) : _buildInstructionsContent(meal),
        ],
      ),
    );
  }

  /// Xây dựng nội dung tab Nguyên liệu
  /// Hiển thị danh sách nguyên liệu với định lượng và nút xem video (nếu có)
  Widget _buildIngredientsContent(Meal meal) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Dành cho 2-4 người ăn',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Color(0xFF3C3C43),
          ),
        ),
        const SizedBox(height: 16),
        
        // Danh sách nguyên liệu (chỉ tên, không có định lượng)
        ...meal.ingredients.map((ingredient) => Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Text(
            ingredient,
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xFF3C3C43),
            ),
          ),
        )).toList(),
        
        const SizedBox(height: 24),
        
        // Section gia vị
        const Text(
          'Đối với bột gia vị',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Color(0xFF3C3C43),
          ),
        ),
        const SizedBox(height: 16),
        
        // Nguyên liệu động từ API với định lượng
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: meal.ingredientsWithMeasures.map((entry) {
            final ingredient = entry.key;
            final measure = entry.value;
            final displayText = measure.isNotEmpty ? '$measure $ingredient' : ingredient;
            
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text(
                displayText,
                style: const TextStyle(
                  fontSize: 14,
                  color: Color(0xFF3C3C43),
                ),
              ),
            );
          }).toList(),
        ),
        
        const SizedBox(height: 32),
        
        // Nút xem video - chỉ hiển thị nếu có YouTube URL
        if (meal.youtube != null && meal.youtube!.isNotEmpty)
          GestureDetector(
            onTap: () {
              // TODO: Mở video YouTube
              print('Mở YouTube: ${meal.youtube}');
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF3CD),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 24,
                    height: 18,
                    decoration: BoxDecoration(
                      color: const Color(0xFFcaa700),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: const Icon(
                      Icons.play_arrow,
                      color: Colors.white,
                      size: 14,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Xem video',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFFcaa700),
                    ),
                  ),
                ],
              ),
            ),
          ),
        
        const SizedBox(height: 100), // Padding dưới
      ],
    );
  }

  /// Xây dựng nội dung tab Chế biến
  /// Hiển thị hướng dẫn chế biến chi tiết của món ăn
  Widget _buildInstructionsContent(Meal meal) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          meal.instructions ?? 'Không có hướng dẫn chế biến',
          style: const TextStyle(
            fontSize: 14,
            color: Color(0xFF3C3C43),
            height: 1.5,
          ),
        ),
        const SizedBox(height: 100), // Padding dưới
      ],
    );
  }

  Widget _buildOldTabSection(Meal meal) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          // Tab buttons
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    _tabController.animateTo(0);
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: _isIngredientTab ? const Color(0xFFB8860B) : Colors.transparent,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Text(
                      'Nguyên liệu',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: _isIngredientTab ? Colors.white : const Color(0xFF8E8E93),
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    _tabController.animateTo(1);
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: !_isIngredientTab ? const Color(0xFFB8860B) : Colors.transparent,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Text(
                      'Chế biến',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: !_isIngredientTab ? Colors.white : const Color(0xFF8E8E93),
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          
          // Tab content
          _isIngredientTab ? _buildIngredientsContent(meal) : _buildInstructionsContent(meal),
        ],
      ),
    );
  }

  Widget _buildIngredientCard(String ingredient, String measure) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Expanded(
            flex: 3,
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                color: Color(0xFFF8F8F8),
              ),
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                child: Image.network(
                  IngredientImageHelper.getIngredientImageUrl(ingredient),
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: const Color(0xFFF8F8F8),
                      child: const Icon(
                        Icons.restaurant,
                        color: Color(0xFFB8860B),
                        size: 24,
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    ingredient,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF8E8E93),
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    measure,
                    style: const TextStyle(
                      fontSize: 10,
                      color: Color(0xFF8E8E93),
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

}
