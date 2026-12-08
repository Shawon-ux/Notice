/// Converts ASCII digits to Bangla digits when the language is Bangla, so
/// "2 h ago" reads "২ ঘণ্টা আগে" rather than mixing scripts.
String localizeDigits(Object value, String languageCode) {
  final text = value.toString();
  if (languageCode != 'bn') return text;
  const bangla = ['০', '১', '২', '৩', '৪', '৫', '৬', '৭', '৮', '৯'];
  final buffer = StringBuffer();
  for (final unit in text.codeUnits) {
    final digit = unit - 0x30;
    buffer.write(
      digit >= 0 && digit <= 9 ? bangla[digit] : String.fromCharCode(unit),
    );
  }
  return buffer.toString();
}
