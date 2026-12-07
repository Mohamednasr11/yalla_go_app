extension StringFormatImage on String {
  String imageProductFormate() {
    return replaceAll(RegExp(r'^\["?|"?\]$|^"|"$'), '');
  }
}
