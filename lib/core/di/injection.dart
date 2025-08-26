import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

import 'injection.config.dart';

/// Instance toàn cục của GetIt service locator
/// Được sử dụng để truy cập các dependencies đã đăng ký
final GetIt getIt = GetIt.instance;

/// Cấu hình và đăng ký tất cả dependencies với GetIt
/// Được gọi trong main() để khởi tạo dependency injection
@InjectableInit()
void configureDependencies() => getIt.init();
