import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import 'weather_model.dart';

class Networking {
  final String apiKey;

  Networking(this.apiKey);

  static const String _host = 'api.openweathermap.org';
  static const String _path = '/data/2.5/weather';

  bool get hasValidApiKey {
    return apiKey.trim().isNotEmpty &&
        apiKey.trim() != 'YOUR_API_KEY';
  }

  Future<WeatherModel> getWeatherByCity(String city) async {
    if (!hasValidApiKey) {
      throw Exception('MISSING_API_KEY');
    }

    final uri = Uri.https(
      _host,
      _path,
      {
        'q': city,
        'appid': apiKey,
        'units': 'metric',
        'lang': 'vi',
      },
    );

    return _request(uri);
  }

  Future<WeatherModel> getWeatherByLocation(
    double latitude,
    double longitude,
  ) async {
    if (!hasValidApiKey) {
      throw Exception('MISSING_API_KEY');
    }

    final uri = Uri.https(
      _host,
      _path,
      {
        'lat': latitude.toString(),
        'lon': longitude.toString(),
        'appid': apiKey,
        'units': 'metric',
        'lang': 'vi',
      },
    );

    return _request(uri);
  }

  Future<WeatherModel> _request(Uri uri) async {
    try {
      print('====================================');
      print('OpenWeather Request');
      print(
        uri.replace(
          queryParameters: {
            ...uri.queryParameters,
            'appid': 'HIDDEN',
          },
        ),
      );
      print('====================================');

      final response = await http
          .get(
            uri,
            headers: {
              'Accept': 'application/json',
            },
          )
          .timeout(const Duration(seconds: 15));

      print('Status Code: ${response.statusCode}');
      print('Response: ${response.body}');

      Map<String, dynamic> body;

      try {
        body = jsonDecode(response.body) as Map<String, dynamic>;
      } catch (_) {
        throw Exception('INVALID_RESPONSE');
      }

      if (response.statusCode == 200) {
        return WeatherModel.fromJson(body);
      }

      final message =
          body['message']?.toString() ?? 'Unknown error';

      switch (response.statusCode) {
        case 401:
          throw Exception(
            'INVALID_API_KEY:$message',
          );

        case 404:
          throw Exception(
            'CITY_NOT_FOUND:$message',
          );

        case 429:
          throw Exception(
            'TOO_MANY_REQUESTS:$message',
          );

        case 500:
        case 502:
        case 503:
        case 504:
          throw Exception(
            'SERVER_ERROR:$message',
          );

        default:
          throw Exception(
            'API_ERROR_${response.statusCode}:$message',
          );
      }
    } on SocketException {
      throw Exception('NO_INTERNET');
    } on HttpException {
      throw Exception('NETWORK_ERROR');
    } on FormatException {
      throw Exception('INVALID_RESPONSE');
    }
  }
}