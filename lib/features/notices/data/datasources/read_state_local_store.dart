import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// Saves read flags on the device so they survive an app restart.
///
/// Stored as `{ "<id>": true|false }`. A saved flag wins over what the
/// server sends, because it is the student's most recent action.
class ReadStateLocalStore {
  const ReadStateLocalStore(this._prefs);

  static const String storageKey = 'notices.read_flags.v1';

  final SharedPreferences _prefs;

  Map<String, bool> readAll() {
    final raw = _prefs.getString(storageKey);
    if (raw == null) return {};
    try {
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      return decoded.map((id, value) => MapEntry(id, value == true));
    } on FormatException {
      return {};
    }
  }

  Future<void> save(Map<String, bool> flags) async {
    final merged = {...readAll(), ...flags};
    await _prefs.setString(storageKey, jsonEncode(merged));
  }
}
