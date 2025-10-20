import 'dart:convert';
import 'dart:io';

import 'package:flutter_application_1/com/services/network/base/base_response.dart';
import 'package:flutter_application_1/com/services/network/base/network_utils.dart';
import 'package:flutter_application_1/com/services/network/base/status_exception.dart';

class AuthService {
  final String baseUrl;
  AuthService({this.baseUrl = 'https://co2srv1.nasc.space/api/v1/mc-proxy'});

  Future<User> login(String email, String password) async {
    final uri = Uri.parse('$baseUrl/users/login');
    final client = HttpClient();

    try {
      final request = await client.postUrl(uri);
      request.headers.contentType = ContentType.json;

      final requestData = {
        'cmd':"users/login",
        'gps':{
          'accuracy':12.097,
          'alt':216.6000061,
          'cgi':'120087',
          'rssi':-121,
          'lat':48.015723,
          'long':37.8075479
        },
        'params':{
          'device':'357220079136910',
          'login':email,
          'passwd':password,
          'release_code':'210101',
          'version':'SL2.D.B.999999'
        },
        'request_id':-358481881546018
      };
      request.write(jsonEncode(requestData));

      final response = await request.close();
      final content = await NetworkUtils.getResponseContent(response);
      if (content is Map<String, dynamic>) {
        return User.fromJson(content);
      } else {
        throw StatusException(-4, 'Invalid response format'); //TODO check status code
      }
    } catch (e) {
      throw StatusException(-5, 'Network error: $e');
    } finally {
      client.close(force: true);
    }
  }
}

class User {
  final int? id;
  final String? email;
  final String? password;
  final String? name;
  final String? surname;
  final String? session;
  final String? sessionStatus;
  final String? jwt;

  User({this.id, this.email, this.password, this.name, this.surname, this.session, this.sessionStatus, this.jwt});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: BaseResponse.parseInt('id', json),
      email: json['email'] as String?,
      password: json['password'] as String?,
      name: json['name'] as String?,
      surname: json['surname'] as String?,
      session: json['session'] as String?,
      sessionStatus: json['session_status'] as String?,
      jwt: json['jwt'] as String?
    );
  }
}