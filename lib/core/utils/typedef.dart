import 'package:dartz/dartz.dart';
import '../error/failures.dart';

typedef ResultFuture<T> = Future<Either<AppFailure, T>>;
typedef DataMap = Map<String, dynamic>;
