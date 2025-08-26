import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../bloc/favorites/favorites_bloc.dart';
import '../../../domain/entities/meal.dart';

/// Màn hình trang cá nhân hiển thị thông tin người dùng và danh sách món ăn yêu thích
/// Bao gồm avatar, thống kê, nút hành động và grid các món ăn yêu thích
class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  /// Khởi tạo state và load danh sách món ăn yêu thích khi mở trang
  @override
  void initState() {
    super.initState();
    // Tải danh sách yêu thích khi mở trang profile
    context.read<FavoritesBloc>().add(const FavoritesEvent.loadFavorites());
  }

  /// Xây dựng UI chính của trang profile
  /// Bao gồm AppBar với nút back và menu, body với các section khác nhau
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: Color(0xFFB8860B),
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'Trang cá nhân',
          style: TextStyle(
            color: Color(0xFFB8860B),
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(
              Icons.more_vert,
              color: Color(0xFFB8860B),
            ),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            _buildProfileHeader(),
            const SizedBox(height: 30),
            _buildStatsSection(),
            const SizedBox(height: 20),
            _buildActionButtons(),
            const SizedBox(height: 30),
            _buildFavoriteRecipesSection(),
          ],
        ),
      ),
    );
  }

  /// Xây dựng header profile với avatar và tên người dùng
  /// Avatar có icon heart ở góc dưới phải để thể hiện tính năng yêu thích
  Widget _buildProfileHeader() {
    return Column(
      children: [
        // Avatar profile với icon heart
        Stack(
          children: [
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.grey[300],
              ),
              child: ClipOval(
                child: Container(
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFF2D2D2D),
                  ),
                  child: const Icon(
                    Icons.person,
                    size: 50,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              right: 0,
              child: Container(
                width: 32,
                height: 32,
                decoration: const BoxDecoration(
                  color: Color(0xFFFF3B30),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.favorite,
                  color: Colors.white,
                  size: 18,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        const Text(
          'Nguyễn Đình Trọng',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w600,
            color: Color(0xFFB8860B),
          ),
        ),
      ],
    );
  }

  /// Xây dựng section thống kê với 3 chỉ số: Recipes, Favorites, Following
  /// Sử dụng BlocBuilder để lấy số lượng favorites thực tế từ state
  Widget _buildStatsSection() {
    return BlocBuilder<FavoritesBloc, FavoritesState>(
      builder: (context, state) {
        int favoriteCount = 0;
        state.whenOrNull(
          loaded: (favoriteMeals) {
            favoriteCount = favoriteMeals.length;
          },
        );
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildStatItem('Recipes', '25'),
            _buildStatItem('Favorites', '$favoriteCount'),
            _buildStatItem('Following', '15'),
          ],
        );
      },
    );
  }

  /// Xây dựng một item thống kê với giá trị và tiêu đề
  /// Hiển thị số lượng ở trên và label ở dưới
  Widget _buildStatItem(String title, String value) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Color(0xFF181B18),
          ),
        ),
        Text(
          title,
          style: const TextStyle(
            fontSize: 12,
            color: Color(0xFF6E6767),
          ),
        ),
      ],
    );
  }

  /// Xây dựng section các nút hành động: Follow và Message
  /// 2 nút được đặt cạnh nhau với style khác nhau
  Widget _buildActionButtons() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: Row(
        children: [
          Expanded(
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFcea700),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                padding: const EdgeInsets.symmetric(vertical: 8),
              ),
              child: const Text(
                'Follow',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFfdfee8),
                foregroundColor: const Color(0xFFcea700),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                padding: const EdgeInsets.symmetric(vertical: 8),
              ),
              child: const Text(
                'Message',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Xây dựng section danh sách món ăn yêu thích
  /// Hiển thị grid 3 cột với các món ăn yêu thích và nút thêm
  Widget _buildFavoriteRecipesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'Danh sách yêu thích',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Color(0xFF3C3C43),
            ),
          ),
        ),
        const SizedBox(height: 16),
        BlocBuilder<FavoritesBloc, FavoritesState>(
          builder: (context, state) {
            return state.when(
              initial: () => const Center(child: CircularProgressIndicator()),
              loading: () => const Center(child: CircularProgressIndicator()),
              loaded: (favoriteMeals) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                    childAspectRatio: 1,
                  ),
                  itemCount: favoriteMeals.length + 1, // favorites + nút thêm
                  itemBuilder: (context, index) {
                    if (index == favoriteMeals.length) {
                      return _buildAddRecipeButton();
                    }
                    return _buildFavoriteRecipeItem(favoriteMeals[index]);
                  },
                ),
              ),
              error: (message) => Center(
                child: Column(
                  children: [
                    Text('Lỗi: $message'),
                    ElevatedButton(
                      onPressed: () {
                        context.read<FavoritesBloc>().add(
                          const FavoritesEvent.loadFavorites(),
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
        const SizedBox(height: 100), // Padding dưới cho navigation
      ],
    );
  }

  /// Xây dựng item món ăn yêu thích trong grid
  /// Hiển thị hình ảnh món ăn và nút xóa khỏi yêu thích
  Widget _buildFavoriteRecipeItem(Meal meal) {
    return GestureDetector(
      onTap: () {
        // Điều hướng đến trang chi tiết món ăn
        // TODO: Implement navigation to meal detail page
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Stack(
            children: [
              // Hình ảnh món ăn
              Image.network(
                meal.thumbnail ?? '',
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Colors.grey[300],
                    child: const Icon(
                      Icons.restaurant,
                      color: Colors.grey,
                      size: 40,
                    ),
                  );
                },
              ),
              // Nút toggle yêu thích (xóa khỏi danh sách)
              Positioned(
                top: 8,
                right: 8,
                child: GestureDetector(
                  onTap: () {
                    // Xóa khỏi danh sách yêu thích
                    context.read<FavoritesBloc>().add(
                      FavoritesEvent.toggleFavorite(meal),
                    );
                  },
                  child: Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.9),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.favorite,
                      color: Color(0xFFFF3B30),
                      size: 14,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Xây dựng nút thêm món ăn mới
  /// Hiển thị icon dấu cộng để người dùng có thể thêm món ăn
  Widget _buildAddRecipeButton() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: const Icon(
        Icons.add,
        size: 40,
        color: Color(0xFFB8860B),
      ),
    );
  }

  /// Xây dựng một item menu với icon, tiêu đề, subtitle và mũi tên
  /// Sử dụng trong các danh sách cài đặt hoặc menu tùy chọn
  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: const Color(0xFFCEA700).withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                color: const Color(0xFFCEA700),
                size: 20,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF181B18),
                    ),
                  ),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF6E6767),
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: Color(0xFF6E6767),
            ),
          ],
        ),
      ),
    );
  }

  /// Xây dựng đường phân cách giữa các menu items
  Widget _buildDivider() {
    return Container(
      height: 1,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      color: const Color(0xFFF8F8F8),
    );
  }

  /// Hiển thị dialog xác nhận đăng xuất
  /// Cho phép người dùng xác nhận hoặc hủy thao tác đăng xuất
  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Text(
            'Đăng xuất',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Color(0xFF181B18),
            ),
          ),
          content: const Text(
            'Bạn có chắc chắn muốn đăng xuất khỏi tài khoản?',
            style: TextStyle(
              fontSize: 14,
              color: Color(0xFF6E6767),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text(
                'Hủy',
                style: TextStyle(
                  color: Color(0xFF6E6767),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                // Thực hiện logic đăng xuất tại đây
                context.go('/');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                'Đăng xuất',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
