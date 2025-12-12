import 'dart:convert';
import '../../../../core/error/exception.dart';
import '../../../../core/network/http_client.dart';
import '../models/location_model.dart';

abstract class LocationRemoteDataSource {
  Future<List<LocationModel>> getAllLocations();
  Future<LocationModel> getLocationDetails(String id, {String? date});
}

class LocationRemoteDataSourceImpl implements LocationRemoteDataSource {
  final HttpClient client;

  LocationRemoteDataSourceImpl({required this.client});

  @override
  Future<List<LocationModel>> getAllLocations() async {
    final response = await client.get('locations');

    if (response.statusCode == 200) {
      final List<dynamic> jsonList = json.decode(response.body);
      final locations = jsonList.map((json) => LocationModel.fromJson(json)).toList();
      return locations;
    } else {
      final errorMessage = json.decode(response.body)['message'] ?? 'Error desconocido';
      throw ServerException(errorMessage);
    }
  }

  @override
  Future<LocationModel> getLocationDetails(String id, {String? date}) async {
    final locationResponse = await client.get('locations/$id');

    if (locationResponse.statusCode != 200) {
      final errorMessage = json.decode(locationResponse.body)['message'] ?? 'Error desconocido';
      throw ServerException(errorMessage);
    }

    final locationJson = json.decode(locationResponse.body);

    final formattedDate = date ?? '';
    final slotsResponse = await client.get('locations/$id/slots?date=$formattedDate');

    if (slotsResponse.statusCode == 200) {
      locationJson['slots'] = json.decode(slotsResponse.body);
    } else {
      locationJson['slots'] = [];
    }

    return LocationModel.fromJson(locationJson);
  }
}