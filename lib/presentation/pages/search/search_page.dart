import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../bloc/search/search_bloc.dart';
import '../../bloc/favorites/favorites_bloc.dart';
import '../../widgets/meal_card.dart';
import '../../widgets/filter_modal.dart';

/// Custom painter để vẽ icon filter hình phễu cho search page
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
    path.moveTo(8, 10);
    path.lineTo(28, 10);
    path.lineTo(24, 16);
    path.lineTo(12, 16);
    path.close();
    
    // Phần dưới hẹp của phễu
    path.moveTo(15, 16);
    path.lineTo(21, 16);
    path.lineTo(19, 26);
    path.lineTo(17, 26);
    path.close();
    
    // Vòng tròn/tay cầm ở dưới
    canvas.drawCircle(Offset(18, 28), 2, paint);
    
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

/// Màn hình tìm kiếm món ăn với thanh search, gợi ý và kết quả
/// Bao gồm tính năng debounce search, hiển thị suggestions và filter
class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  /// Controller để quản lý text input trong search bar
  final TextEditingController _searchController = TextEditingController();
  /// Focus node để theo dõi trạng thái focus của search bar
  final FocusNode _focusNode = FocusNode();
  /// Biến kiểm soát hiển thị danh sách gợi ý
  bool _showSuggestions = false;
  
  /// Danh sách gợi ý từ API
  List<String> _apiSuggestions = [];
  /// Timer để debounce search requests
  Timer? _debounceTimer;

  /// Khởi tạo state và listener cho focus node
  /// Hiển thị suggestions khi search bar được focus và có text
  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() {
      setState(() {
        _showSuggestions = _focusNode.hasFocus && _searchController.text.isNotEmpty;
      });
    });
  }

  /// Xử lý thay đổi text trong search bar với debounce 500ms
  /// Gửi request lấy suggestions nếu query không rỗng
  void _onSearchChanged(String query) {
    _debounceTimer?.cancel();
    _debounceTimer = Timer(const Duration(milliseconds: 500), () {
      if (query.isNotEmpty) {
        context.read<SearchBloc>().add(SearchEvent.getSuggestions(query));
        setState(() {
          _showSuggestions = _focusNode.hasFocus;
        });
      } else {
        setState(() {
          _apiSuggestions = [];
          _showSuggestions = false;
        });
      }
    });
  }

  /// Giải phóng resources khi widget bị dispose
  @override
  void dispose() {
    _debounceTimer?.cancel();
    _searchController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  /// Xây dựng UI chính của search page
  /// Bao gồm header với search bar và filter, content với suggestions hoặc kết quả
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: BlocListener<SearchBloc, SearchState>(
                listener: (context, state) {
                  state.whenOrNull(
                    suggestionsLoaded: (suggestions) {
                      setState(() {
                        _apiSuggestions = suggestions;
                        _showSuggestions = _focusNode.hasFocus && _searchController.text.isNotEmpty;
                      });
                    },
                  );
                },
                child: _showSuggestions ? _buildSuggestions() : _buildContent(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Xây dựng header với search bar và nút filter
  /// Search bar có icon search, placeholder và xử lý onChanged/onSubmitted
  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 36,
              decoration: BoxDecoration(
                color: const Color(0xFF787880).withOpacity(0.12),
                borderRadius: BorderRadius.circular(8),
              ),
              child: TextField(
                controller: _searchController,
                focusNode: _focusNode,
                decoration: const InputDecoration(
                  hintText: 'Tìm kiếm...',
                  hintStyle: TextStyle(
                    color: Color(0xFF3C3C43),
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  ),
                  prefixIcon: Icon(
                    Icons.search,
                    color: Color(0xFF3C3C43),
                    size: 16,
                  ),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 8),
                ),
                onChanged: (value) {
                  _onSearchChanged(value);
                  setState(() {
                    _showSuggestions = _focusNode.hasFocus && value.isNotEmpty;
                  });
                },
                onSubmitted: (query) {
                  if (query.trim().isNotEmpty) {
                    setState(() {
                      _showSuggestions = false;
                    });
                    _focusNode.unfocus();
                    // Thực hiện tìm kiếm
                    context.read<SearchBloc>().add(SearchEvent.searchMeals(query.trim()));
                  }
                },
              ),
            ),
          ),
          const SizedBox(width: 16),
          GestureDetector(
            onTap: () => _showFilterModal(),
            child: SizedBox(
              width: 36,
              height: 36,
              child: CustomPaint(
                painter: FilterIconPainter(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Xây dựng danh sách gợi ý tìm kiếm
  /// Hiển thị ListView với các suggestion từ API, có thể tap để chọn
  Widget _buildSuggestions() {
    return Container(
      color: Colors.white,
      child: ListView.builder(
        itemCount: _apiSuggestions.length,
        itemBuilder: (context, index) {
          final suggestion = _apiSuggestions[index];
          return ListTile(
            leading: const Icon(
              Icons.search,
              color: Color(0xFF8E8E93),
              size: 20,
            ),
            title: Text(
              suggestion,
              style: const TextStyle(
                fontSize: 16,
                color: Color(0xFF3C3C43),
              ),
            ),
            trailing: const Icon(
              Icons.arrow_forward_ios,
              color: Color(0xFFB8860B),
              size: 16,
            ),
            onTap: () {
              _searchController.text = suggestion;
              setState(() {
                _showSuggestions = false;
              });
              _focusNode.unfocus();
              // Thực hiện tìm kiếm với suggestion được chọn
              context.read<SearchBloc>().add(SearchEvent.searchMeals(suggestion));
            },
          );
        },
      ),
    );
  }

  /// Xây dựng nội dung chính hiển thị kết quả tìm kiếm
  /// Sử dụng BlocBuilder để lắng nghe SearchState và hiển thị UI tương ứng
  Widget _buildContent() {
    return BlocBuilder<SearchBloc, SearchState>(
      builder: (context, state) {
        return state.when(
          initial: () => const SizedBox.shrink(),
          loading: () => const Center(child: CircularProgressIndicator()),
          loaded: (meals) => Padding(
            padding: const EdgeInsets.all(16),
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.75,
                crossAxisSpacing: 12,
                mainAxisSpacing: 16,
              ),
              itemCount: meals.length,
              itemBuilder: (context, index) {
                final meal = meals[index];
                return _buildSearchResultCard(meal);
              },
            ),
          ),
          suggestionsLoaded: (suggestions) => const SizedBox.shrink(),
          error: (message) => Center(child: Text('Lỗi: $message')),
        );
      },
    );
  }

  /// Xây dựng card hiển thị kết quả tìm kiếm cho từng món ăn
  /// Bao gồm hình ảnh, nút yêu thích, tên món ăn và thông tin thêm
  Widget _buildSearchResultCard(dynamic meal) {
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Phần hình ảnh
            Expanded(
              flex: 3,
              child: Stack(
                children: [
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                      image: DecorationImage(
                        image: NetworkImage(meal.thumbnail ?? ''),
                        fit: BoxFit.cover,
                        onError: (exception, stackTrace) {
                          // Xử lý lỗi load hình ảnh
                        },
                      ),
                    ),
                    child: meal.thumbnail == null || meal.thumbnail!.isEmpty
                        ? Container(
                            color: const Color(0xFF2D2D2D),
                            child: Center(
                              child: Text(
                                meal.name ?? 'Món ăn không rõ tên',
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
                          )
                        : null,
                  ),
                  // Icon trái tim yêu thích
                  Positioned(
                    top: 8,
                    right: 8,
                    child: BlocBuilder<FavoritesBloc, FavoritesState>(
                      builder: (context, favoritesState) {
                        bool isFavorite = false;
                        
                        if (favoritesState is FavoritesLoaded) {
                          isFavorite = favoritesState.meals.any((favMeal) => favMeal.id == meal.id);
                        }
                        
                        return GestureDetector(
                          onTap: () {
                            context.read<FavoritesBloc>().add(
                              FavoritesEvent.toggleFavorite(meal),
                            );
                          },
                          child: Container(
                            width: 24,
                            height: 24,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.9),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              isFavorite ? Icons.favorite : Icons.favorite_border,
                              color: const Color(0xFFFF3B30),
                              size: 14,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            
            // Phần nội dung
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      meal.name ?? 'Món ăn không rõ tên',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF3C3C43),
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            const Text(
                              'Bởi',
                              style: TextStyle(
                                fontSize: 10,
                                color: Color(0xFF8E8E93),
                              ),
                            ),
                            const SizedBox(width: 4),
                            const Text(
                              'Little Pony',
                              style: TextStyle(
                                fontSize: 10,
                                color: Color(0xFF8E8E93),
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            const Icon(
                              Icons.access_time,
                              size: 12,
                              color: Color(0xFFcea700),
                            ),
                            const SizedBox(width: 4),
                            const Text(
                              '20ph',
                              style: TextStyle(
                                fontSize: 10,
                                color: Color(0xFF8E8E93),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const Spacer(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecipeCard() {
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image section
          Expanded(
            flex: 3,
            child: Stack(
              children: [
                Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: Color(0xFF2D2D2D),
                    borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                  ),
                  child: const Center(
                    child: Text(
                      'Thai Beef Salad',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
                // Heart icon
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.favorite,
                      color: Color(0xFFFF3B30),
                      size: 14,
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          // Content section
          Expanded(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Salad bò kiểu Thái',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF3C3C43),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Text(
                        'By',
                        style: TextStyle(
                          fontSize: 10,
                          color: Color(0xFF8E8E93),
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Expanded(
                        child: Text(
                          'Little Pony',
                          style: TextStyle(
                            fontSize: 10,
                            color: Color(0xFF8E8E93),
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      const Icon(
                        Icons.access_time,
                        size: 12,
                        color: Color(0xFF8E8E93),
                      ),
                      const SizedBox(width: 4),
                      const Text(
                        '20m',
                        style: TextStyle(
                          fontSize: 10,
                          color: Color(0xFF8E8E93),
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

  /// Hiển thị modal bottom sheet chứa filter options
  /// Sử dụng FilterModal widget đã được tạo riêng
  void _showFilterModal() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const FilterModal(),
    );
  }
}
