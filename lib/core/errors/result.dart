import 'app_failure.dart';

/// A functional Result type that encapsulates either a successful value [T]
/// or an [AppFailure].
abstract class Result<T> {
  const Result();

  const factory Result.success(T data) = Success<T>;
  const factory Result.failure(AppFailure failure) = Failure<T>;

  bool get isSuccess => this is Success<T>;
  bool get isFailure => this is Failure<T>;

  T? get dataOrNull {
    final self = this;
    if (self is Success<T>) return self.data;
    return null;
  }

  AppFailure? get failureOrNull {
    final self = this;
    if (self is Failure<T>) return self.failure;
    return null;
  }

  R when<R>({
    required R Function(T data) success,
    required R Function(AppFailure failure) failure,
  }) {
    final self = this;
    if (self is Success<T>) {
      return success(self.data);
    } else if (self is Failure<T>) {
      return failure(self.failure);
    }
    throw StateError('Unhandled Result subtype');
  }

  Result<R> map<R>(R Function(T data) transform) {
    final self = this;
    if (self is Success<T>) {
      return Result.success(transform(self.data));
    } else if (self is Failure<T>) {
      return Result.failure(self.failure);
    }
    throw StateError('Unhandled Result subtype');
  }
}

class Success<T> extends Result<T> {
  final T data;
  const Success(this.data);

  @override
  String toString() => 'Success($data)';

  @override
  bool operator ==(Object other) =>
      identical(this, other) || (other is Success<T> && other.data == data);

  @override
  int get hashCode => data.hashCode;
}

class Failure<T> extends Result<T> {
  final AppFailure failure;
  const Failure(this.failure);

  @override
  String toString() => 'Failure($failure)';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Failure<T> && other.failure == failure);

  @override
  int get hashCode => failure.hashCode;
}
