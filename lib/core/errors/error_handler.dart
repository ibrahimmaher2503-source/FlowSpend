import 'dart:io';
import 'package:flutter/services.dart';
import 'app_exception.dart';
import 'failure.dart';

class ErrorHandler {
  static Failure handle(dynamic error) {
    if (error is Failure) {
      return error;
    }

    if (error is AppException) {
      if (error is NetworkException) {
        return const NetworkFailure();
      } else if (error is AuthException) {
        return ServerFailure(error.message);
      } else if (error is DatabaseException) {
        return CacheFailure(error.message);
      } else {
        return UnknownFailure(error.message);
      }
    }

    if (error is FormatException) {
      return const UnknownFailure('خطأ في صيغة البيانات');
    }

    if (error is SocketException || error is HttpException) {
      return const NetworkFailure();
    }

    if (error is PlatformException) {
      return UnknownFailure(error.message ?? 'حدث خطأ في النظام');
    }

    return UnknownFailure(error.toString());
  }

  static String message(Failure failure) {
    return failure.message;
  }
}
