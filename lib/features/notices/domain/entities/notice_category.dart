/// Category of a notice. Unknown keys from the API fall back to [general]
/// rather than crashing the list.
enum NoticeCategory {
  exams,
  classes,
  general;

  static NoticeCategory fromKey(String key) {
    return NoticeCategory.values.firstWhere(
      (c) => c.name == key.toLowerCase(),
      orElse: () => NoticeCategory.general,
    );
  }
}
