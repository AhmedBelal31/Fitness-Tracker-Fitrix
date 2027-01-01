import '../networking/api_constants.dart';

class ImageUrlHelper {
  static const String baseUrl = ApiEndpoints.serverBaseUrl;

  static String getFullImageUrl(String? imageUrl) {
    if (imageUrl == null || imageUrl.isEmpty) {
      return '';
    }

    if (imageUrl.startsWith('http://') || imageUrl.startsWith('https://')) {
      return imageUrl;
    }

    if (imageUrl.startsWith('/')) {
      return '$baseUrl$imageUrl';
    }

    return '$baseUrl/$imageUrl';
  }

  static bool isValidImageUrl(String? imageUrl) {
    return imageUrl != null && imageUrl.isNotEmpty;
  }

  static String getPlaceholderImageUrl() {
    return '';
  }
}
