import 'package:yalla_go_app/core/app_assets/images.dart';

class ImageResolver {
  static String resolve(String? url, {String? categoryName}) {
    // 1. Cleanup logic (Platzi API quirks like brackets and quotes)
    final cleanedUrl = url
            ?.replaceAll('[', '')
            .replaceAll(']', '')
            .replaceAll('"', '')
            .trim() ??
        '';

    // 2. Filter out known bad/non-image URLs early so fallbacks can trigger
    final isLikelyPlaceholder = cleanedUrl.contains('placehold.co') ||
                                cleanedUrl.contains('placeimg.com');
    final isSearchUrl = cleanedUrl.contains('google.com/search');
    final isBrokenImgur = cleanedUrl.contains('imgur.com/a/'); // Albums aren't direct images

    // 3. If we have a REAL direct image URL, USE IT.
    // Otherwise, we move to thematic fallbacks.
    if (cleanedUrl.isNotEmpty && 
        cleanedUrl.startsWith('http') && 
        !isLikelyPlaceholder && 
        !isSearchUrl && 
        !isBrokenImgur) {
      return cleanedUrl;
    }

    // 4. Thematic Mapping (Fallback for missing/junk/placeholder URLs)
    final name = categoryName?.toLowerCase() ?? '';
    
    if (name.contains('elect') ||
        name.contains('tech') ||
        name.contains('comp')) {
      return 'https://images.unsplash.com/photo-1498049794561-7780e7231661?q=80&w=2070&auto=format&fit=crop';
    } else if (name.contains('cloth') ||
        name.contains('fashion') ||
        name.contains('wear')) {
      return 'https://images.unsplash.com/photo-1523381210434-271e8be1f52b?q=80&w=2070&auto=format&fit=crop';
    } else if (name.contains('shoes') ||
        name.contains('sneaker') ||
        name.contains('foot')) {
      return 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?q=80&w=2070&auto=format&fit=crop';
    } else if (name.contains('groc') ||
        name.contains('food') ||
        name.contains('fruit')) {
      return 'https://images.unsplash.com/photo-1542838132-92c53300491e?q=80&w=2074&auto=format&fit=crop';
    } else if (name.contains('furn') ||
        name.contains('home') ||
        name.contains('interior')) {
      return 'https://images.unsplash.com/photo-1524758631624-e2822e304c36?q=80&w=2070&auto=format&fit=crop';
    } else if (name.contains('watch') || name.contains('clock')) {
      return 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?q=80&w=1999&auto=format&fit=crop';
    } else if (name.contains('anim') ||
        name.contains('toy') ||
        name.contains('game')) {
      return 'https://images.unsplash.com/photo-1534447677768-be436bb09401?q=80&w=2094&auto=format&fit=crop';
    }

    // 5. Final generic fallback
    return 'https://images.unsplash.com/photo-1555421689-491a97ff2040?q=80&w=2070&auto=format&fit=crop';
  }

  /// Resolves user avatar, falling back to local asset if external URL is
  /// hostile or missing.
  static String resolveAvatar(String? url) {
    if (url == null ||
        url.isEmpty ||
        url.contains('pravatar.cc') ||
        url.contains('flaticon.com')) {
      return AppImages.user;
    }
    return url;
  }
}
