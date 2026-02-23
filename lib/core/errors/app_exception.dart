abstract class AppException implements Exception {
  final String message;

  const AppException([this.message = 'حدث خطأ غير متوقع']);
}

class NetworkException extends AppException {
  const NetworkException([super.message = 'لا يوجد اتصال بالإنترنت']);
}

class AuthException extends AppException {
  const AuthException([super.message = 'خطأ في المصادقة']);
}

class DatabaseException extends AppException {
  const DatabaseException([super.message = 'خطأ في قاعدة البيانات']);
}

class ParseException extends AppException {
  const ParseException([super.message = 'خطأ في معالجة البيانات']);
}
