import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/meal.dart';
import '../bloc/favorites/favorites_bloc.dart';

/// Widget card hiển thị thông tin món ăn với hình ảnh, tên và tính năng yêu thích
/// Có thể được sử dụng trong danh sách món ăn, grid view hoặc featured section
class MealCard extends StatelessWidget {
  /// Đối tượng món ăn chứa thông tin cần hiển thị
  final Meal meal;
  /// Callback được gọi khi người dùng tap vào card
  final VoidCallback onTap;
  /// Có hiển thị icon yêu thích hay không (mặc định: true)
  final bool showFavorite;

  const MealCard({
    super.key,
    required this.meal,
    required this.onTap,
    this.showFavorite = true,
  });

  /// Xây dựng UI cho meal card
  /// Bao gồm: hình ảnh, rating badge, thời gian nấu, icon yêu thích và tên món ăn
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Phần hình ảnh món ăn với cached loading và error handling
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                  child: CachedNetworkImage(
                    imageUrl: meal.thumbnail ?? '',
                    height: 110,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    // Hiển thị loading indicator khi đang tải ảnh
                    placeholder: (context, url) => Container(
                      height: 110,
                      color: const Color(0xFFF8F8F8),
                      child: const Center(
                        child: CircularProgressIndicator(),
                      ),
                    ),
                    // Hiển thị icon mặc định khi không tải được ảnh
                    errorWidget: (context, url, error) => Container(
                      height: 110,
                      color: const Color(0xFFF8F8F8),
                      child: const Center(
                        child: Icon(
                          Icons.image,
                          size: 48,
                          color: Color(0xFF6E6767),
                        ),
                      ),
                    ),
                  ),
                ),
                
                // Badge đánh giá sao ở góc trên bên trái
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
            
            // Content section
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                  // Phần thời gian nấu và icon yêu thích
                  Row(
                    children: [
                      // Icon đồng hồ với màu vàng đặc trưng
                      const Icon(
                        Icons.access_time,
                        size: 14,
                        color: Color(0xFFefd503),
                      ),
                      const SizedBox(width: 4),
                      const Text(
                        '30 phút',
                        style: TextStyle(
                          fontSize: 12,
                          color: Color(0xFF6E6767),
                        ),
                      ),
                      const Spacer(),
                      // Icon yêu thích có thể toggle được
                      if (showFavorite)
                        BlocBuilder<FavoritesBloc, FavoritesState>(
                          builder: (context, state) {
                            // Kiểm tra món ăn có trong danh sách yêu thích không
                            final isFavorite = state.maybeWhen(
                              loaded: (favorites) => favorites.any((fav) => fav.id == meal.id),
                              orElse: () => false,
                            );
                            
                            return GestureDetector(
                              onTap: () {
                                // Toggle trạng thái yêu thích khi tap
                                context.read<FavoritesBloc>().add(
                                  FavoritesEvent.toggleFavorite(meal),
                                );
                              },
                              child: Icon(
                                isFavorite ? Icons.favorite : Icons.favorite_border,
                                color: isFavorite ? const Color(0xFFFF3B30) : const Color(0xFF6E6767),
                                size: 18,
                              ),
                            );
                          },
                        ),
                    ],
                  ),
                  
                  const SizedBox(height: 6),
                  
                  // Tên món ăn với giới hạn 2 dòng
                  Flexible(
                    child: Text(
                      meal.name,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF292626),
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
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
}
