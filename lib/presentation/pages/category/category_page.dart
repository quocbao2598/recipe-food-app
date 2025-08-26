import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../bloc/category/category_bloc.dart';
import '../../widgets/meal_card.dart';

/// Màn hình hiển thị danh sách món ăn theo danh mục được chọn
/// Sử dụng CategoryBloc để tải và quản lý danh sách meals
class CategoryPage extends StatefulWidget {
  /// Tên danh mục để hiển thị và tải dữ liệu
  final String categoryName;

  const CategoryPage({
    super.key,
    required this.categoryName,
  });

  @override
  State<CategoryPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends State<CategoryPage> {
  /// Khởi tạo state và tải danh sách món ăn cho danh mục
  /// Gửi event tới CategoryBloc để load meals theo categoryName
  @override
  void initState() {
    super.initState();
    // Gửi event để tải món ăn theo danh mục từ BLoC instance hiện tại
    context.read<CategoryBloc>().add(
      CategoryEvent.loadMealsByCategory(widget.categoryName),
    );
  }

  /// Xây dựng UI cho category page
  /// Bao gồm: AppBar với tên danh mục, GridView hiển thị meals, error handling
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text('Công thức ${widget.categoryName}'),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => context.go('/'),
          ),
        ),
        body: BlocBuilder<CategoryBloc, CategoryState>(
          builder: (context, state) {
            return state.when(
              // Trạng thái khởi tạo - hiển thị loading
              initial: () => const Center(child: CircularProgressIndicator()),
              // Trạng thái đang tải - hiển thị loading
              loading: () => const Center(child: CircularProgressIndicator()),
              // Trạng thái đã tải xong - hiển thị danh sách hoặc empty state
              loaded: (meals, category) => meals.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.restaurant,
                            size: 64,
                            color: Colors.grey,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'Không tìm thấy công thức nào trong ${widget.categoryName}',
                            style: const TextStyle(
                              fontSize: 18,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    )
                  // Hiển thị danh sách món ăn trong grid layout 2 cột
                  : GridView.builder(
                      padding: const EdgeInsets.all(16),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 0.8,
                        crossAxisSpacing: 16,
                        mainAxisSpacing: 16,
                      ),
                      itemCount: meals.length,
                      itemBuilder: (context, index) {
                        final meal = meals[index];
                        return MealCard(
                          meal: meal,
                          // Navigate tới meal detail khi tap
                          onTap: () => context.go('/meal/${meal.id}'),
                        );
                      },
                    ),
              // Trạng thái lỗi - hiển thị error message và nút retry
              error: (message) => Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.error, size: 64, color: Colors.red),
                    const SizedBox(height: 16),
                    Text(
                      'Lỗi: $message',
                      style: const TextStyle(fontSize: 16),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        // Thử tải lại dữ liệu khi tap retry
                        context.read<CategoryBloc>().add(
                          CategoryEvent.loadMealsByCategory(widget.categoryName),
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
}
