import 'dart:convert';
import 'package:flutter/foundation.dart';

class PrettyPrintJson {
  static void printJson(dynamic json, {String? title}) {
    try {
      final encoder = JsonEncoder.withIndent('  ');
      final prettyString = encoder.convert(json);
      
      if (title != null) {
        debugPrint('$title');
      }
      debugPrint(prettyString);
    } catch (e) {
      debugPrint('Failed to pretty print JSON: $e');
      debugPrint(json.toString());
    }
  }
}
