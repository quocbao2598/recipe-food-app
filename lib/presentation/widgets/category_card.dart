import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../domain/entities/category.dart';

/// Widget card hiển thị danh mục món ăn với hình ảnh và tên
/// Được sử dụng trong horizontal scroll view ở màn hình Home
class CategoryCard extends StatelessWidget {
  /// Đối tượng category chứa thông tin danh mục
  final Category category;
  /// Callback được gọi khi người dùng tap vào card
  final VoidCallback onTap;

  const CategoryCard({
    super.key,
    required this.category,
    required this.onTap,
  });

  /// Xây dựng UI cho category card
  /// Bao gồm: hình ảnh danh mục và tên danh mục
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 80,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Hình ảnh danh mục với cached loading
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: const Color(0xFFF8F8F8),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: CachedNetworkImage(
                  imageUrl: category.thumbnail ?? '',
                  fit: BoxFit.cover,
                  // Hiển thị loading khi đang tải ảnh
                  placeholder: (context, url) => Container(
                    color: const Color(0xFFF8F8F8),
                    child: const Center(
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                      ),
                    ),
                  ),
                  // Hiển thị icon mặc định khi lỗi
                  errorWidget: (context, url, error) => Container(
                    color: const Color(0xFFF8F8F8),
                    child: const Icon(
                      Icons.category,
                      color: Color(0xFF6E6767),
                      size: 24,
                    ),
                  ),
                ),
              ),
            ),
            
            const SizedBox(height: 8),
            
            // Tên danh mục với giới hạn 2 dòng
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Text(
                category.name,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF292626),
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
