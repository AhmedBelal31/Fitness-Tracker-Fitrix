import 'package:fitrix/core/helpers/image_url_helper.dart';
import 'package:fitrix/core/networking/api_constants.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ImageUrlHelper', () {
    test('uses ApiEndpoints.serverBaseUrl as single source of truth', () {
      expect(ImageUrlHelper.baseUrl, ApiEndpoints.serverBaseUrl);
    });

    test('returns empty string for null or empty url', () {
      expect(ImageUrlHelper.getFullImageUrl(null), '');
      expect(ImageUrlHelper.getFullImageUrl(''), '');
    });

    test('returns absolute http/https url unchanged', () {
      const url = 'https://cdn.example.com/img.png';
      expect(ImageUrlHelper.getFullImageUrl(url), url);
    });

    test('prefixes relative path with server base url', () {
      expect(
        ImageUrlHelper.getFullImageUrl('/uploads/a.png'),
        '${ApiEndpoints.serverBaseUrl}/uploads/a.png',
      );
      expect(
        ImageUrlHelper.getFullImageUrl('uploads/a.png'),
        '${ApiEndpoints.serverBaseUrl}/uploads/a.png',
      );
    });
  });
}
