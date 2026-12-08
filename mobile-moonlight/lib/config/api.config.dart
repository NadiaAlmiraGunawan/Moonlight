import 'dart:io' show Platform;
import 'package:flutter/foundation.dart' show kIsWeb;

class ApiConfig {
  static String get baseUrl {
    if (kIsWeb) {
      return 'http://localhost:3000/api';
    } else if (Platform.isAndroid) {
      return 'http://127.0.0.1:3000/api';
    } else {
      return 'http://localhost:3000/api';
    }
  }

  static String get imageUrl {
    if (kIsWeb) {
      return 'http://localhost:3000/uploads/';
    } else if (Platform.isAndroid) {
      return 'http://127.0.0.1:3000/uploads/';
    } else {
      return 'http://localhost:3000/uploads/';
    }
  }
}