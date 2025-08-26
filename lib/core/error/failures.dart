class AppFailure {
  final String message;
  final int? code;

  const AppFailure({
    required this.message,
    this.code,
  });

  @override
  String toString() => 'AppFailure(message: $message, code: $code)';
}

class NetworkFailure extends AppFailure {
  const NetworkFailure({required super.message, super.code});
}

class ServerFailure extends AppFailure {
  const ServerFailure({required super.message, super.code});
}

class CacheFailure extends AppFailure {
  const CacheFailure({required super.message, super.code});
}
