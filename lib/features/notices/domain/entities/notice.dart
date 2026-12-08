import 'package:freezed_annotation/freezed_annotation.dart';

import 'notice_category.dart';

part 'notice.freezed.dart';

/// A school notice as the app understands it, independent of the API shape.
@freezed
abstract class Notice with _$Notice {
  const Notice._();

  const factory Notice({
    required String id,
    required NoticeCategory category,
    required String titleEn,
    required String titleBn,
    required String bodyEn,
    required String bodyBn,
    required DateTime publishedAt,
    required bool isRead,

    /// Optional link shown as an attachment chip.
    String? link,
  }) = _Notice;

  /// Title in the given language, falling back to English if missing.
  String title(String languageCode) =>
      languageCode == 'bn' && titleBn.isNotEmpty ? titleBn : titleEn;

  /// Body in the given language, falling back to English if missing.
  String body(String languageCode) =>
      languageCode == 'bn' && bodyBn.isNotEmpty ? bodyBn : bodyEn;

  bool get hasLink => link != null && link!.isNotEmpty;
}
