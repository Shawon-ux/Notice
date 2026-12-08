import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/notice.dart';
import '../../domain/entities/notice_category.dart';

part 'notice_dto.freezed.dart';
part 'notice_dto.g.dart';

/// Wire format of one notice (snake_case keys, see build.yaml).
@freezed
abstract class NoticeDto with _$NoticeDto {
  const NoticeDto._();

  const factory NoticeDto({
    required String id,
    required String category,
    required String titleEn,
    required String titleBn,
    required String bodyEn,
    required String bodyBn,
    required DateTime publishedAt,
    required bool isRead,
    String? link,
  }) = _NoticeDto;

  factory NoticeDto.fromJson(Map<String, dynamic> json) =>
      _$NoticeDtoFromJson(json);

  Notice toDomain() => Notice(
    id: id,
    category: NoticeCategory.fromKey(category),
    titleEn: titleEn,
    titleBn: titleBn,
    bodyEn: bodyEn,
    bodyBn: bodyBn,
    publishedAt: publishedAt.toLocal(),
    isRead: isRead,
    link: link,
  );
}

/// Response of `GET /notices`.
@freezed
abstract class NoticeFeedDto with _$NoticeFeedDto {
  const factory NoticeFeedDto({
    required DateTime serverTime,
    @Default(<NoticeDto>[]) List<NoticeDto> notices,
  }) = _NoticeFeedDto;

  factory NoticeFeedDto.fromJson(Map<String, dynamic> json) =>
      _$NoticeFeedDtoFromJson(json);
}
