extension StringExtensions on String? {
  bool get isNullOrEmpty => this == null || this!.trim().isEmpty;

  String capitalize() {
    if (isNullOrEmpty) return '';
    if (this!.length == 1) return this!.toUpperCase();
    return '${this![0].toUpperCase()}${this!.substring(1)}';
  }

  bool get isArabic {
    if (isNullOrEmpty) return false;
    // Regex matches Arabic characters (including ranges for standard and extended)
    return RegExp(r'[\u0600-\u06FF\u0750-\u077F\u08A0-\u08FF]+')
        .hasMatch(this!);
  }
}
