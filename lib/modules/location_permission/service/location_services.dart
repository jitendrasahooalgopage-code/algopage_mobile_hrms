import 'dart:convert';

import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;

class LocationService {

  Future<String> getAddress(Position position) async {

    final uri = Uri.https(
      'nominatim.openstreetmap.org',
      '/reverse',
      {
        'format': 'jsonv2',
        'lat': position.latitude.toString(),
        'lon': position.longitude.toString(),
      },
    );

    final response = await http.get(
      uri,
      headers: {
        'User-Agent': 'FlutterApp',
      },
    );

    if (response.statusCode == 200) {

      final data = jsonDecode(response.body);

      return data['display_name'] ?? '';

    } else {

      throw Exception('Failed to fetch address');
    }
  }
}