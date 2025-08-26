import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'core/di/injection.dart';
import 'presentation/app.dart';

/// Entry point của ứng dụng Recipe App
/// Khởi tạo Hive cho local storage và cấu hình dependency injection
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Khởi tạo Hive cho việc lưu trữ dữ liệu local (favorites)
  await Hive.initFlutter();
  
  // Cấu hình dependency injection với Get_it
  configureDependencies();
  
  runApp(const RecipeApp());
}

/// Root widget của Recipe App
/// Wrap App widget chính và khởi tạo toàn bộ ứng dụng
class RecipeApp extends StatelessWidget {
  const RecipeApp({super.key});

  /// Xây dựng widget tree gốc cho ứng dụng
  /// Trả về App widget chứa các BLoC providers và routing
  @override
  Widget build(BuildContext context) {
    return const App();
  }
}
