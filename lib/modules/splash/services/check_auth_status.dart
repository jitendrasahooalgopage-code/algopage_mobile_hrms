import '../../../core/storage/storage_service.dart';

class CheckAuthStatus {
  static bool get isLoggedIn {
    final token = StorageService.getToken();
    return token != null && token.isNotEmpty;
  }
}