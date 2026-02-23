sealed class Failure {
  final String message;
  const Failure(this.message);
}

class NetworkFailure extends Failure {
  const NetworkFailure([super.message = 'لا يوجد اتصال بالإنترنت']);
}

class ServerFailure extends Failure {
  const ServerFailure([super.message = 'خطأ في الخادم، يرجى المحاولة لاحقاً']);
}

class CacheFailure extends Failure {
  const CacheFailure([super.message = 'فشل في قراءة البيانات المحلية']);
}

class UnknownFailure extends Failure {
  const UnknownFailure([super.message = 'حدث خطأ غير معروف']);
}
