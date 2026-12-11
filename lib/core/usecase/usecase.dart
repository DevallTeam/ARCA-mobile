import 'package:fpdart/fpdart.dart';
import 'package:register_help_app/core/error/failure.dart';

abstract interface class UseCase<T, P> {
  Future<Either<Failure, T>> call(P params);
}

final class NoParams {
  const NoParams();
}
