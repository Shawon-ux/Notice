import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/entities/notice_category.dart';

/// Icon and label for each category, kept in one place.
extension NoticeCategoryVisuals on NoticeCategory {
  IconData get icon => switch (this) {
    NoticeCategory.exams => Icons.campaign_outlined,
    NoticeCategory.classes => Icons.videocam_outlined,
    NoticeCategory.general => Icons.description_outlined,
  };

  String get label => 'categories.$name'.tr();
}
