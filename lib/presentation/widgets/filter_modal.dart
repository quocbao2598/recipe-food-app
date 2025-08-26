import 'package:flutter/material.dart';

/// Custom painter để vẽ icon filter hình phễu
/// Sử dụng Canvas API để vẽ hình phễu với phần trên rộng và phần dưới hẹp
class FilterIconPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFB8860B)
      ..style = PaintingStyle.fill;

    // Vẽ hình phễu
    final path = Path();
    
    // Phần trên rộng của phễu
    path.moveTo(2, 2);
    path.lineTo(22, 2);
    path.lineTo(18, 8);
    path.lineTo(6, 8);
    path.close();
    
    // Phần dưới hẹp của phễu
    path.moveTo(9, 8);
    path.lineTo(15, 8);
    path.lineTo(13, 18);
    path.lineTo(11, 18);
    path.close();
    
    // Vòng tròn/tay cầm ở dưới
    canvas.drawCircle(Offset(12, 20), 2, paint);
    
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

/// Modal bottom sheet để hiển thị các tùy chọn lọc
/// Bao gồm 3 nhóm filter: Danh mục, Nguyên liệu, Khu vực
class FilterModal extends StatefulWidget {
  const FilterModal({super.key});

  @override
  State<FilterModal> createState() => _FilterModalState();
}

class _FilterModalState extends State<FilterModal> {
  /// Danh sách các danh mục đã chọn
  final Set<String> _selectedCategories = {'Danh mục 1'};
  /// Danh sách các nguyên liệu đã chọn
  final Set<String> _selectedIngredients = {'Thịt gà'};
  /// Danh sách các khu vực đã chọn
  final Set<String> _selectedRegions = {'Long An'};

  /// Xây dựng UI chính của filter modal
  /// Chiếm 85% chiều cao màn hình với header, content và bottom button
  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.85,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: Column(
        children: [
          // Header với nút đóng, tiêu đề và nút đặt lại
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              border: Border(
                bottom: BorderSide(color: Color(0xFFE0E0E0), width: 1),
              ),
            ),
            child: SizedBox(
              height: 60,
              child: Stack(
                children: [
                  // Nút X ở góc trên trái
                  Positioned(
                    top: 0,
                    left: 0,
                    child: GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const Icon(
                        Icons.close,
                        size: 24,
                        color: Color(0xFF3C3C43),
                      ),
                    ),
                  ),
                  // Text "Lọc" căn trái, dưới nút X
                  Positioned(
                    top: 30,
                    left: 0,
                    child: const Text(
                      'Lọc',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF3C3C43),
                      ),
                    ),
                  ),
                  // Nút "Đặt lại" cùng hàng với text "Lọc"
                  Positioned(
                    top: 30,
                    right: 0,
                    child: GestureDetector(
                      onTap: () {
                        // Logic reset filters
                        setState(() {
                          _selectedCategories.clear();
                          _selectedIngredients.clear();
                          _selectedRegions.clear();
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: const Color(0xFFfcffc2),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: const Text(
                          'Đặt lại',
                          style: TextStyle(
                            color: Color(0xFFefd503),
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Nội dung chính với các section filter
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Section Danh mục
                  _buildSection(
                    title: 'Danh mục',
                    icon: Icons.restaurant_menu,
                    items: ['Danh mục 1', 'Danh mục 2', 'Danh mục', 'Danh mục 3', 'Danh mục 4'],
                    selectedItems: _selectedCategories,
                    onItemToggle: (item) {
                      setState(() {
                        if (_selectedCategories.contains(item)) {
                          _selectedCategories.remove(item);
                        } else {
                          _selectedCategories.add(item);
                        }
                      });
                    },
                  ),

                  const SizedBox(height: 24),

                  // Section Nguyên liệu
                  _buildSection(
                    title: 'Nguyên liệu',
                    icon: Icons.eco,
                    items: ['Thịt gà', 'Thịt heo', 'Danh mục', 'Ức gà', 'Chân gà'],
                    selectedItems: _selectedIngredients,
                    onItemToggle: (item) {
                      setState(() {
                        if (_selectedIngredients.contains(item)) {
                          _selectedIngredients.remove(item);
                        } else {
                          _selectedIngredients.add(item);
                        }
                      });
                    },
                  ),

                  const SizedBox(height: 16),

                  // Section Khu vực
                  _buildSection(
                    title: 'Khu vực',
                    icon: Icons.location_on,
                    items: ['Long An', 'Hà Nội', 'TP.HCM', 'Đà Nẵng', 'Cần Thơ'],
                    selectedItems: _selectedRegions,
                    onItemToggle: (item) {
                      setState(() {
                        if (_selectedRegions.contains(item)) {
                          _selectedRegions.remove(item);
                        } else {
                          _selectedRegions.add(item);
                        }
                      });
                    },
                  ),
                  
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),

          // Nút xác nhận ở cuối
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              border: Border(
                top: BorderSide(color: Color(0xFFE0E0E0), width: 1),
              ),
            ),
            child: SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  // Áp dụng filters
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFcea700),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                ),
                child: const Text(
                  'Xác nhận',
                  style: TextStyle(
                    color: Colors.white,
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

  /// Xây dựng section filter với danh sách các item có thể chọn
  /// Sử dụng Wrap để hiển thị các item dạng chip
  Widget _buildFilterSection(
    List<String> items,
    Set<String> selectedItems,
    Function(String) onItemToggle,
  ) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: items.map((item) {
        final isSelected = selectedItems.contains(item);
        return GestureDetector(
          onTap: () => onItemToggle(item),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: isSelected ? const Color(0xFFcea700) : Colors.transparent,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: isSelected ? const Color(0xFFcea700) : const Color(0xFFE0E0E0),
              ),
            ),
            child: Text(
              item,
              style: TextStyle(
                color: isSelected ? Colors.white : const Color(0xFF3C3C43),
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  /// Xây dựng một section filter hoàn chỉnh với header và danh sách items
  /// Bao gồm icon, tiêu đề và các chip có thể chọn
  Widget _buildSection({
    required String title,
    required IconData icon,
    required List<String> items,
    required Set<String> selectedItems,
    required Function(String) onItemToggle,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header của section với icon và tiêu đề
        Row(
          children: [
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: const Color(0xFF3C3C43),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Icon(
                icon,
                size: 16,
                color: Colors.white,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Color(0xFF3C3C43),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),

        // Danh sách các items dạng chip
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: items.map((item) {
            final isSelected = selectedItems.contains(item);
            return GestureDetector(
              onTap: () => onItemToggle(item),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: isSelected ? const Color(0xFFcea700) : Colors.transparent,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isSelected ? const Color(0xFFcea700) : const Color(0xFFE0E0E0),
                  ),
                ),
                child: Text(
                  item,
                  style: TextStyle(
                    color: isSelected ? Colors.white : const Color(0xFF3C3C43),
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
