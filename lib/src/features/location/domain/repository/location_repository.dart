import '../entities/location_entity.dart';

abstract class LocationRepository {
  Future<List<LocationEntity>> getAllLocations();
  Future<LocationEntity> getLocationDetails(String id, {String? date});
}