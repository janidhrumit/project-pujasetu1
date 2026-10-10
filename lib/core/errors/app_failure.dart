import 'failure_type.dart';

/// Structured application failure class that provides both user-facing messages
/// and technical details for logging/debugging.
class AppFailure implements Exception {
  final String message;
  final FailureType type;
  final String? technicalDetails;
  final int? statusCode;

  const AppFailure({
    required this.message,
    this.type = FailureType.unknown,
    this.technicalDetails,
    this.statusCode,
  });

  factory AppFailure.network({String? message, String? details}) => AppFailure(
        message: message ?? 'Network connection error. Please check your internet.',
        type: FailureType.network,
        technicalDetails: details,
      );

  factory AppFailure.unauthorized({String? message, String? details}) =>
      AppFailure(
        message: message ?? 'Session expired or unauthorized. Please log in again.',
        type: FailureType.unauthorized,
        technicalDetails: details,
        statusCode: 401,
      );

  factory AppFailure.forbidden({String? message, String? details}) => AppFailure(
        message: message ?? 'You do not have permission to access this resource.',
        type: FailureType.forbidden,
        technicalDetails: details,
        statusCode: 403,
      );

  factory AppFailure.notFound({String? message, String? details}) => AppFailure(
        message: message ?? 'The requested item was not found.',
        type: FailureType.notFound,
        technicalDetails: details,
        statusCode: 404,
      );

  factory AppFailure.validation({required String message, String? details}) =>
      AppFailure(
        message: message,
        type: FailureType.validation,
        technicalDetails: details,
      );

  factory AppFailure.server({String? message, String? details, int? code}) =>
      AppFailure(
        message: message ?? 'Server error encountered. Please try again later.',
        type: FailureType.server,
        technicalDetails: details,
        statusCode: code ?? 500,
      );

  @override
  String toString() =>
      'AppFailure(type: $type, message: $message, details: $technicalDetails, status: $statusCode)';
}
