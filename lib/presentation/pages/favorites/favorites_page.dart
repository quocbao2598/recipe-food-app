import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../bloc/favorites/favorites_bloc.dart';
import '../../widgets/meal_card.dart';

/// Màn hình hiển thị danh sách món ăn yêu thích với 2 tab: Video và Công thức
/// Sử dụng TabController để chuyển đổi giữa các tab
class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> with TickerProviderStateMixin {
  /// Controller để quản lý việc chuyển đổi giữa 2 tabs
  late TabController _tabController;
  /// Biến theo dõi tab hiện tại (true: Video, false: Công thức)
  bool _isVideoTab = true;

  /// Khởi tạo TabController và listener để cập nhật UI khi chuyển tab
  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(() {
      setState(() {
        _isVideoTab = _tabController.index == 0;
      });
    });
  }

  /// Giải phóng TabController khi widget bị hủy
  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  /// Xây dựng UI chính cho favorites page
  /// Bao gồm header, tab bar và nội dung tương ứng với tab được chọn
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            _buildTabBar(),
            Expanded(
              child: _isVideoTab ? _buildVideoContent() : _buildRecipeContent(),
            ),
          ],
        ),
      ),
    );
  }

  /// Xây dựng header với nút back và tiêu đề
  /// Sử dụng Spacer để căn giữa tiêu đề
  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: const Icon(
              Icons.arrow_back_ios,
              color: Color(0xFF3C3C43),
              size: 20,
            ),
          ),
          const Spacer(),
          const Text(
            'Công thức',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Color(0xFFB8860B),
            ),
          ),
          const Spacer(),
          const SizedBox(width: 20), // Cân bằng với nút back
        ],
      ),
    );
  }

  /// Xây dựng custom tab bar với 2 tabs: Video và Công thức
  /// Thay đổi màu sắc dựa trên tab được chọn
  Widget _buildTabBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () => _tabController.animateTo(0),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  color: _isVideoTab ? const Color(0xFFB8860B) : const Color(0xFFF5F5DC),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Text(
                  'Video',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: _isVideoTab ? Colors.white : const Color(0xFFB8860B),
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
              onTap: () => _tabController.animateTo(1),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  color: !_isVideoTab ? const Color(0xFFB8860B) : const Color(0xFFF5F5DC),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Text(
                  'Công thức',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: !_isVideoTab ? Colors.white : const Color(0xFFB8860B),
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Xây dựng nội dung tab Video
  /// Hiển thị danh sách video của các món ăn yêu thích hoặc empty state
  Widget _buildVideoContent() {
    return BlocBuilder<FavoritesBloc, FavoritesState>(
      builder: (context, state) {
        return state.when(
          initial: () => const Center(child: CircularProgressIndicator()),
          loading: () => const Center(child: CircularProgressIndicator()),
          loaded: (favorites) {
            if (favorites.isEmpty) {
              return const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.video_library,
                      size: 64,
                      color: Color(0xFF8E8E93),
                    ),
                    SizedBox(height: 16),
                    Text(
                      'Chưa có video nào',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF3C3C43),
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Hãy thêm món ăn yêu thích để xem video!',
                      style: TextStyle(
                        fontSize: 14,
                        color: Color(0xFF8E8E93),
                      ),
                    ),
                  ],
                ),
              );
            }
            
            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: favorites.length,
              itemBuilder: (context, index) {
                final meal = favorites[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  child: _buildVideoCard(meal),
                );
              },
            );
          },
          error: (message) => Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error, size: 64, color: Colors.red),
                const SizedBox(height: 16),
                Text(
                  'Lỗi: $message',
                  style: const TextStyle(fontSize: 16),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  /// Xây dựng card hiển thị video cho từng món ăn
  /// Bao gồm thumbnail, play button, rating, thông tin món ăn
  Widget _buildVideoCard(meal) {
    return GestureDetector(
      onTap: () {
        if (meal.youtube != null && meal.youtube!.isNotEmpty) {
          // Mở video YouTube (có thể dùng url_launcher hoặc webview)
          print('Opening YouTube: ${meal.youtube}');
        }
      },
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Video thumbnail
            Stack(
              children: [
                Container(
                  height: 200,
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                  ),
                  child: ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                    child: meal.thumbnail != null
                        ? Image.network(
                            meal.thumbnail!,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) => Container(
                              color: const Color(0xFF2D2D2D),
                              child: const Center(
                                child: Icon(
                                  Icons.play_circle_outline,
                                  color: Colors.white,
                                  size: 48,
                                ),
                              ),
                            ),
                          )
                        : Container(
                            color: const Color(0xFF2D2D2D),
                            child: const Center(
                              child: Icon(
                                Icons.play_circle_outline,
                                color: Colors.white,
                                size: 48,
                              ),
                            ),
                          ),
                  ),
                ),
                // Play button overlay
                const Positioned.fill(
                  child: Center(
                    child: Icon(
                      Icons.play_circle_outline,
                      color: Colors.white,
                      size: 48,
                    ),
                  ),
                ),
                // Stars rating (top-left)
                Positioned(
                  top: 8,
                  left: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                    decoration: BoxDecoration(
                      color: const Color(0xFFefd503),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.star,
                          color: Colors.white,
                          size: 12,
                        ),
                        const SizedBox(width: 4),
                        const Text(
                          '5',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            
            // Content
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Text(
                        '1 tiếng 20 phút',
                        style: TextStyle(
                          color: Color(0xFF0043b3),
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const Spacer(),
                      GestureDetector(
                        onTap: () {
                          context.read<FavoritesBloc>().add(
                            FavoritesEvent.toggleFavorite(meal),
                          );
                        },
                        child: const Icon(
                          Icons.favorite,
                          color: Color(0xFFFF3B30),
                          size: 20,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    meal.name ?? 'Unknown Recipe',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF3C3C43),
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          color: const Color(0xFFB8860B),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.person,
                          color: Colors.white,
                          size: 12,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        meal.area ?? 'Unknown Chef',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFFB8860B),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Xây dựng nội dung tab Công thức
  /// Hiển thị grid các MealCard của món ăn yêu thích
  Widget _buildRecipeContent() {
    return BlocBuilder<FavoritesBloc, FavoritesState>(
      builder: (context, state) {
        return state.when(
          initial: () => const Center(child: CircularProgressIndicator()),
          loading: () => const Center(child: CircularProgressIndicator()),
          loaded: (favorites) {
            if (favorites.isEmpty) {
              return const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.restaurant_menu,
                      size: 64,
                      color: Color(0xFF8E8E93),
                    ),
                    SizedBox(height: 16),
                    Text(
                      'Chưa có công thức nào',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF3C3C43),
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Hãy thêm công thức yêu thích của bạn!',
                      style: TextStyle(
                        fontSize: 14,
                        color: Color(0xFF8E8E93),
                      ),
                    ),
                  ],
                ),
              );
            }
            
            return GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.8,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              itemCount: favorites.length,
              itemBuilder: (context, index) {
                final meal = favorites[index];
                return MealCard(
                  meal: meal,
                  onTap: () => context.go('/meal/${meal.id}'),
                );
              },
            );
          },
          error: (message) => Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error, size: 64, color: Colors.red),
                const SizedBox(height: 16),
                Text(
                  'Lỗi: $message',
                  style: const TextStyle(fontSize: 16),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
