import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../bloc/home/home_bloc.dart';
import '../../widgets/filter_modal.dart';
import '../../../domain/entities/category.dart';
import '../main_navigation.dart';
import '../../widgets/category_card.dart';
import '../../widgets/meal_card.dart';
import '../../../domain/entities/meal.dart';
import '../../../domain/usecases/get_random_meal.dart';
import '../../../core/di/injection.dart';
import '../../bloc/favorites/favorites_bloc.dart';

/// Màn hình chính của ứng dụng hiển thị featured recipes, categories và recent recipes
/// Sử dụng HomeBloc để quản lý state và tải dữ liệu từ API
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  /// Khởi tạo state và tải dữ liệu ban đầu
  /// Gọi HomeBloc để load random meal và categories khi màn hình được tạo
  @override
  void initState() {
    super.initState();
    // Tải dữ liệu khi trang được khởi tạo
    context.read<HomeBloc>().add(const LoadRandomMeal());
    context.read<HomeBloc>().add(const LoadCategories());
  }

  /// Tải nhiều món ăn ngẫu nhiên khác nhau cho featured section và recent recipes
  /// Sử dụng delay nhỏ giữa các lần gọi API để đảm bảo lấy được các món ăn khác nhau
  /// [count]: số lượng món ăn cần tải (mặc định: 4)
  Future<List<Meal>> _loadMultipleRandomMeals({int count = 4}) async {
    final getRandomMeal = getIt<GetRandomMeal>();
    final List<Meal> meals = [];
    
    for (int i = 0; i < count; i++) {
      final result = await getRandomMeal();
      result.fold(
        (failure) => null,
        (meal) => meals.add(meal),
      );
      // Thêm delay nhỏ để lấy các món ăn ngẫu nhiên khác nhau
      await Future.delayed(const Duration(milliseconds: 100));
    }
    
    return meals;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      body: SafeArea(
        child: BlocBuilder<HomeBloc, HomeState>(
          builder: (context, state) {
            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(context),
                  _buildFeaturedSection(state),
                  _buildCategoriesSection(context, state),
                  _buildIngredientsSection(),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Search bar
          GestureDetector(
            onTap: () {
              // Navigate to search page
              MainNavigationState.instance?.switchToTab(1);
            },
            child: Container(
              height: 36,
              decoration: BoxDecoration(
                color: const Color(0xFF787880).withOpacity(0.12),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Row(
                children: [
                  SizedBox(width: 16),
                  Icon(
                    Icons.search,
                    color: Color(0xFF3C3C43),
                    size: 16,
                  ),
                  SizedBox(width: 8),
                  Text(
                    'Tìm kiếm sản phẩm',
                    style: TextStyle(
                      color: Color(0xFF3C3C43),
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          
          Row(
            children: [
              const Text(
                'TP. Hồ Chí Minh',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF3C3C43),
                ),
              ),
              const Spacer(),
              GestureDetector(
                onTap: () => _showFilterModal(context),
                child: const Text(
                  'Xem tất cả',
                  style: TextStyle(
                    fontSize: 14,
                    color: Color(0xFFcaa700),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFeaturedSection(HomeState state) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          SizedBox(
            height: 240,
            child: state.isLoading 
              ? const Center(child: CircularProgressIndicator())
              : FutureBuilder<List<Meal>>(
                  future: _loadMultipleRandomMeals(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    
                    final meals = snapshot.data ?? [];
                    if (meals.isEmpty) {
                      return const Center(child: Text('No meals available'));
                    }
                    
                    return ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: meals.length.clamp(0, 4),
                      itemBuilder: (context, index) {
                        return Container(
                          width: 280,
                          margin: EdgeInsets.only(right: index == 0 ? 16 : 0),
                          child: _buildFeaturedCard(meals[index]),
                        );
                      },
                    );
                  },
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeaturedCard(Meal? meal) {
    if (meal == null) {
      return Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Colors.grey[300],
        ),
        child: const Center(
          child: Text('No meal data'),
        ),
      );
    }
    return GestureDetector(
      onTap: () => context.go('/meal/${meal.id}'),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Meal image
            Expanded(
              flex: 3,
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                    child: Image.network(
                      meal.thumbnail ?? '',
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: Colors.grey[300],
                          child: const Center(
                            child: Icon(Icons.image_not_supported, size: 50),
                          ),
                        );
                      },
                    ),
                  ),
                  // Rating badge
                  Positioned(
                    top: 12,
                    left: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: const Color(0xFFefcc3a),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.star, color: Colors.white, size: 12),
                          SizedBox(width: 4),
                          Text(
                            '4.2',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            // Content section
            Expanded(
              flex: 2,
              child: ClipRect(
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Time info và heart icon
                      Row(
                        children: [
                          Text(
                            '1 tiếng 20 phút',
                            style: TextStyle(
                              color: const Color(0xFF0043b3),
                              fontSize: 11,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const Spacer(),
                          BlocBuilder<FavoritesBloc, FavoritesState>(
                            builder: (context, state) {
                              final isFavorite = state.maybeWhen(
                                loaded: (favorites) => favorites.any((fav) => fav.id == meal.id),
                                orElse: () => false,
                              );
                              
                              return GestureDetector(
                                onTap: () {
                                  context.read<FavoritesBloc>().add(
                                    FavoritesEvent.toggleFavorite(meal),
                                  );
                                },
                                child: Container(
                                  width: 20,
                                  height: 20,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                    border: Border.all(color: Colors.grey[300]!, width: 1),
                                  ),
                                  child: Icon(
                                    isFavorite ? Icons.favorite : Icons.favorite_border,
                                    color: isFavorite ? const Color(0xFFFF3B30) : Colors.grey,
                                    size: 12,
                                  ),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 2),
                      
                      // Title
                      Expanded(
                        child: Text(
                          meal.name,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF3C3C43),
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      
                      // Author
                      Row(
                        children: [
                          Container(
                            width: 20,
                            height: 20,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: Color(0xFFcaa700),
                            ),
                            child: const Icon(
                              Icons.person,
                              color: Colors.white,
                              size: 12,
                            ),
                          ),
                          const SizedBox(width: 6),
                          const Expanded(
                            child: Text(
                              'Đinh Trọng Phúc',
                              style: TextStyle(
                                color: Color(0xFF8E8E93),
                                fontSize: 10,
                                fontWeight: FontWeight.w500,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoriesSection(BuildContext context, HomeState state) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section header
          Row(
            children: [
              const Text(
                'Danh mục',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF3C3C43),
                ),
              ),
              const Spacer(),
              GestureDetector(
                onTap: () => _showFilterModal(context),
                child: const Text(
                  'Xem tất cả',
                  style: TextStyle(
                    fontSize: 14,
                    color: Color(0xFFcaa700),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          
          // Category chips with All option
          BlocBuilder<HomeBloc, HomeState>(
            builder: (context, state) {
              if (state.categories.isEmpty) {
                return SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _buildCategoryChip('All', true, null),
                      const SizedBox(width: 8),
                      _buildCategoryChip('Danh mục 1', false, null),
                      const SizedBox(width: 8),
                      _buildCategoryChip('Danh mục 2', false, null),
                      const SizedBox(width: 8),
                      _buildCategoryChip('Danh mục', false, null),
                    ],
                  ),
                );
              }
              
              return SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _buildCategoryChip('All', state.selectedCategory == null, null),
                    const SizedBox(width: 8),
                    for (int i = 0; i < state.categories.length; i++) ...[
                      _buildCategoryChip(
                        state.categories[i].name, 
                        state.selectedCategory?.name == state.categories[i].name,
                        state.categories[i],
                      ),
                      if (i < state.categories.length - 1) const SizedBox(width: 8),
                    ],
                  ],
                ),
              );
            },
          ),
          const SizedBox(height: 20),
          
          // Meals grid based on selected category
          BlocBuilder<HomeBloc, HomeState>(
            builder: (context, state) {
              if (state.isMealsLoading) {
                return const SizedBox(
                  height: 200,
                  child: Center(child: CircularProgressIndicator()),
                );
              }
              
              if (state.selectedCategory == null) {
                // Show categories when no category is selected (All is selected)
                if (!state.isCategoriesLoading && state.categories.isNotEmpty) {
                  return SizedBox(
                    height: 180,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: state.categories.length,
                      itemBuilder: (context, index) {
                        final category = state.categories[index];
                        return Container(
                          width: 120,
                          margin: EdgeInsets.only(right: index == state.categories.length - 1 ? 0 : 16),
                          child: _buildCategoryItemWithData(category),
                        );
                      },
                    ),
                  );
                }
              } else {
                // Show meals in single horizontal row when a specific category is selected
                if (state.meals.isNotEmpty) {
                  return SizedBox(
                    height: 180,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: state.meals.length,
                      itemBuilder: (context, index) {
                        final meal = state.meals[index];
                        return Container(
                          width: 120,
                          margin: EdgeInsets.only(right: index == state.meals.length - 1 ? 0 : 16),
                          child: _buildMealItem(meal),
                        );
                      },
                    ),
                  );
                }
              }
              
              return const SizedBox(
                height: 180,
                child: Center(
                  child: Text('Không có dữ liệu'),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryChip(String label, bool isSelected, Category? category) {
    return GestureDetector(
      onTap: () {
        context.read<HomeBloc>().add(HomeEvent.categorySelected(category));
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFcaa700) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? const Color(0xFFcaa700) : const Color(0xFFE5E5E7),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: isSelected ? Colors.white : const Color(0xFF3C3C43),
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryItem() {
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
        mainAxisSize: MainAxisSize.min,
        children: [
          // Image placeholder
          Expanded(
            flex: 3,
            child: Container(
              decoration: const BoxDecoration(
                color: Color(0xFF2D2D2D),
                borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
              ),
              child: const Center(
                child: Text(
                  'Trứng chiên',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ),
          
          // Content
          Expanded(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.all(6),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Trứng chiên',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF3C3C43),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 1),
                  const Text(
                    'Tạo bởi Trần Đình Trọng',
                    style: TextStyle(
                      fontSize: 8,
                      color: Color(0xFF8E8E93),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const Spacer(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.access_time,
                            size: 9,
                            color: Color(0xFF8E8E93),
                          ),
                          const SizedBox(width: 2),
                          const Text(
                            '20p',
                            style: TextStyle(
                              fontSize: 8,
                              color: Color(0xFF8E8E93),
                            ),
                          ),
                        ],
                      ),
                      Container(
                        width: 16,
                        height: 16,
                        decoration: const BoxDecoration(
                          color: Color(0xFFB8860B),
                          borderRadius: BorderRadius.all(Radius.circular(8)),
                        ),
                        child: const Icon(
                          Icons.bookmark,
                          size: 9,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryItemWithData(Category category) {
    return GestureDetector(
      onTap: () => context.go('/category/${category.name}'),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 110,
              padding: const EdgeInsets.fromLTRB(10, 35, 10, 8),
              decoration: BoxDecoration(
                color: const Color(0xFFfcffc2),
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: ClipRect(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      category.name,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFFa47804),
                      ),
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 1),
                    const Text(
                      'Tạo bởi Trần Đình Trọng',
                      style: TextStyle(
                        fontSize: 8,
                        color: Color(0xFF8E8E93),
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const Spacer(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          '20 phút',
                          style: TextStyle(
                            fontSize: 8,
                            color: Color(0xFF504c4c),
                          ),
                        ),
                        Container(
                          width: 16,
                          height: 16,
                          decoration: BoxDecoration(
                            color: const Color(0xFFcaa700),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: const Icon(
                            Icons.bookmark,
                            size: 10,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          
          Positioned(
            top: 25,
            left: 20,
            right: 20,
            child: Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.15),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: ClipOval(
                child: category.thumbnail != null
                    ? Image.network(
                        category.thumbnail!,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Container(
                          color: const Color(0xFF2D2D2D),
                          child: Center(
                            child: Text(
                              category.name.substring(0, 1),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      )
                    : Container(
                        color: const Color(0xFF2D2D2D),
                        child: Center(
                          child: Text(
                            category.name.substring(0, 1),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIngredientsSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Công thức gần đây',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Color(0xFF3C3C43),
            ),
          ),
          const SizedBox(height: 16),
          
          // Recent recipes horizontal list
          BlocBuilder<HomeBloc, HomeState>(
            builder: (context, state) {
              // Load multiple different recent recipes
              return FutureBuilder<List<Meal>>(
                future: _loadMultipleRandomMeals(count: 6),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const SizedBox(
                      height: 140,
                      child: Center(child: CircularProgressIndicator()),
                    );
                  }
                  
                  final recentRecipes = snapshot.data ?? [];
                  
                  if (recentRecipes.isEmpty) {
                    return SizedBox(
                      height: 140,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: 6,
                        itemBuilder: (context, index) {
                          return Container(
                            width: 120,
                            margin: EdgeInsets.only(right: index == 5 ? 0 : 16),
                            child: _buildIngredientItem(),
                          );
                        },
                      ),
                    );
                  }
                  
                  return SizedBox(
                    height: 140,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: recentRecipes.length,
                      itemBuilder: (context, index) {
                        final meal = recentRecipes[index];
                        return Container(
                          width: 120,
                          margin: EdgeInsets.only(right: index == recentRecipes.length - 1 ? 0 : 16),
                          child: _buildRecentRecipeItem(meal),
                        );
                      },
                    ),
                  );
                },
              );
            },
          ),
          const SizedBox(height: 16),
          
          // Nguyên liệu section
          const Text(
            'Nguyên liệu',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Color(0xFF3C3C43),
            ),
          ),
          const SizedBox(height: 16),
          
          // Category chips for ingredients
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _buildCategoryChip('Danh mục 1', true, null),
              _buildCategoryChip('Danh mục 2', false, null),
              _buildCategoryChip('Danh mục', false, null),
              _buildCategoryChip('Danh mục 3', false, null),
            ],
          ),
          const SizedBox(height: 100),
        ],
      ),
    );
  }

  /// Xây dựng item món ăn với dữ liệu thật từ API
  /// Hiển thị thumbnail tròn chồng lên container thông tin
  Widget _buildMealItem(Meal meal) {
    return GestureDetector(
      onTap: () => context.go('/meal/${meal.id}'),
      child: SizedBox(
        width: 120,
        height: 180,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                height: 110,
                padding: const EdgeInsets.fromLTRB(10, 35, 10, 8),
                decoration: BoxDecoration(
                  color: const Color(0xFFfcffc2),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: ClipRect(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        meal.name,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFFa47804),
                        ),
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 1),
                      Text(
                        meal.category ?? '',
                        style: const TextStyle(
                          fontSize: 8,
                          color: Color(0xFF8E8E93),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        meal.area ?? '',
                        style: const TextStyle(
                          fontSize: 8,
                          color: Color(0xFF8E8E93),
                          fontWeight: FontWeight.w500,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const Spacer(),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            '20 phút',
                            style: TextStyle(
                              fontSize: 8,
                              color: Color(0xFF0055ff),
                            ),
                          ),
                          Container(
                            width: 16,
                            height: 16,
                            decoration: BoxDecoration(
                              color: const Color(0xFFcaa700),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: const Icon(
                              Icons.bookmark,
                              size: 10,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            
            Positioned(
              top: 25,
              left: 20,
              right: 20,
              child: Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.15),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: ClipOval(
                  child: meal.thumbnail != null
                      ? Image.network(
                          meal.thumbnail!,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => Container(
                            color: const Color(0xFF2D2D2D),
                            child: Center(
                              child: Text(
                                meal.name.substring(0, 1),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        )
                      : Container(
                          color: const Color(0xFF2D2D2D),
                          child: Center(
                            child: Text(
                              meal.name.substring(0, 1),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Xây dựng item nguyên liệu mặc định với dữ liệu tĩnh
  /// Sử dụng cho fallback khi không có dữ liệu từ API
  Widget _buildIngredientItem() {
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
        mainAxisSize: MainAxisSize.min,
        children: [
          // Image placeholder
          Expanded(
            flex: 3,
            child: Container(
              decoration: const BoxDecoration(
                color: Color(0xFF2D2D2D),
                borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
              ),
              child: const Center(
                child: Text(
                  'Trứng chiên',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ),
          
          // Content
          Expanded(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.all(6),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Trứng chiên',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF3C3C43),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Expanded(
                        child: Text(
                          'Nguyễn Đình Trọng',
                          style: TextStyle(
                            fontSize: 8,
                            color: Color(0xFF8E8E93),
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Xây dựng item công thức gần đây với dữ liệu từ API
  /// Hiển thị hình ảnh món ăn và thông tin cơ bản
  Widget _buildRecentRecipeItem(Meal meal) {
    return GestureDetector(
      onTap: () => context.go('/meal/${meal.id}'),
      child: Container(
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
          mainAxisSize: MainAxisSize.min,
          children: [
            // Meal image from API
            Expanded(
              flex: 3,
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                child: meal.thumbnail != null
                    ? Image.network(
                        meal.thumbnail!,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Container(
                          color: const Color(0xFF2D2D2D),
                          child: Center(
                            child: Text(
                              meal.name,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.w500,
                              ),
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                      )
                    : Container(
                        color: const Color(0xFF2D2D2D),
                        child: Center(
                          child: Text(
                            meal.name,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.w500,
                            ),
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
              ),
            ),
            
            // Content
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.all(4),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      meal.name,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFFa47804),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 1),
                    Row(
                      children: [
                        Container(
                          width: 6,
                          height: 6,
                          decoration: BoxDecoration(
                            color: Colors.grey[300],
                            borderRadius: BorderRadius.circular(3),
                          ),
                        ),
                        const SizedBox(width: 2),
                        const Expanded(
                          child: Text(
                            'Nguyễn Đình Trọng',
                            style: TextStyle(
                              fontSize: 10,
                              color: Color(0xFF0043b3),
                              fontWeight: FontWeight.bold,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Hiển thị modal bottom sheet chứa filter options
  /// Sử dụng FilterModal widget đã được tạo riêng
  void _showFilterModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const FilterModal(),
    );
  }
}
