import 'dart:convert';
import 'dart:io';

import 'package:flutter_application_1/com/services/network/base/base_response.dart';
import 'package:flutter_application_1/com/services/network/base/status_exception.dart';

class NetworkUtils {

  static Future<Object?> getResponseContent(HttpClientResponse response) async {
    if (response.statusCode != 200) {
      throw StatusException(response.statusCode, 'HTTP error: ${response.statusCode}');
    }

    final body = await response.transform(utf8.decoder).join();
    final responseData = jsonDecode(body);
    final baseResponse = BaseResponse.fromJson(responseData);
    if (baseResponse.status == null || baseResponse.status != 0) {
      throw StatusException(baseResponse.status ?? -1, baseResponse.message ?? 'Unknown error');
    }

    return baseResponse.resposne;
  }
}