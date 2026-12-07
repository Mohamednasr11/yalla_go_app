class FontFamilyHelper {
  FontFamilyHelper._();

  static final FontFamilyHelper _instance = FontFamilyHelper._();

  static FontFamilyHelper get instance => _instance;
  static const String tajawalArabic = 'Tajawal';
  static const String latoEnglish = 'Lato';

  static String localizedFontFamily(String languageCode) {
    return tajawalArabic;
  }
}
