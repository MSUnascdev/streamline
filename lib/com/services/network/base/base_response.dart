class BaseResponse {
  final int? status;
  final String? message;
  final int? requestId;
  final Object? resposne;

  BaseResponse({this.status, this.message, this.requestId, this.resposne});

  factory BaseResponse.fromJson(Map<String, dynamic> json) {
    return BaseResponse(
      status: parseInt('status', json),
      message: parseString('message', json),
      requestId: parseInt('request_id', json),
      resposne: json['response']
    );
  }

  static String? parseString(String key, Map<String, dynamic> json) {
    return json[key] as String?;
  }

  static int? parseInt(String key, Map<String, dynamic> json) {
    if (json[key] is int) {
      return json[key];
    } else if (json[key] != null) {
      return int.tryParse(json[key].toString());
    }
    return null;
  }
}
