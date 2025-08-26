import 'package:flutter/material.dart';

/// Phiên bản mới của trang profile với giao diện được cải tiến
/// Không sử dụng BLoC, hiển thị dữ liệu tĩnh (static data)
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  /// Xây dựng UI chính của trang profile với layout được cải tiến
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
  /// Avatar có icon heart ở góc dưới phải thể hiện tính năng yêu thích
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

  /// Xây dựng section thống kê với 3 chỉ số: Bài viết, Người theo dõi, Theo dõi
  /// Hiển thị dữ liệu tĩnh vì không kết nối với BLoC
  Widget _buildStatsSection() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildStatItem('Bài viết', '100'),
        _buildStatItem('Người theo dõi', '100'),
        _buildStatItem('Theo dõi', '100'),
      ],
    );
  }

  /// Xây dựng một item thống kê với label và số đếm
  /// Hiển thị số lượng ở trên và nhãn ở dưới
  Widget _buildStatItem(String label, String count) {
    return Column(
      children: [
        Text(
          count,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color(0xFF3C3C43),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            color: Color(0xFF8E8E93),
          ),
        ),
      ],
    );
  }

  /// Xây dựng section các nút hành động: Follow và Message
  /// 2 nút được đặt cạnh nhau với style khác nhau (Container thay vì ElevatedButton)
  Widget _buildActionButtons() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 44,
              decoration: BoxDecoration(
                color: const Color(0xFFB8860B),
                borderRadius: BorderRadius.circular(22),
              ),
              child: const Center(
                child: Text(
                  'Follow',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Container(
              height: 44,
              decoration: BoxDecoration(
                color: const Color(0xFFF2F2F7),
                borderRadius: BorderRadius.circular(22),
              ),
              child: const Center(
                child: Text(
                  'Message',
                  style: TextStyle(
                    color: Color(0xFFB8860B),
                    fontSize: 16,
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

  /// Xây dựng section danh sách món ăn yêu thích
  /// Hiển thị grid 3 cột với 8 món ăn giả lập và 1 nút thêm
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
        Padding(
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
            itemCount: 9, // 8 món ăn + 1 nút thêm
            itemBuilder: (context, index) {
              if (index == 8) {
                return _buildAddRecipeButton();
              }
              return _buildRecipeItem();
            },
          ),
        ),
        const SizedBox(height: 100), // Padding dưới cho navigation
      ],
    );
  }

  /// Xây dựng item món ăn giả lập trong grid
  /// Hiển thị placeholder với icon restaurant vì không có dữ liệu thực tế
  Widget _buildRecipeItem() {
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
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Container(
          color: Colors.grey[300],
          child: const Icon(
            Icons.restaurant,
            color: Colors.grey,
            size: 40,
          ),
        ),
      ),
    );
  }

  /// Xây dựng nút thêm món ăn mới
  /// Hiển thị icon dấu cộng trên nền màu vàng để người dùng có thể thêm món ăn
  Widget _buildAddRecipeButton() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: const Color(0xFFB8860B),
      ),
      child: const Icon(
        Icons.add,
        color: Colors.white,
        size: 40,
      ),
    );
  }
}
