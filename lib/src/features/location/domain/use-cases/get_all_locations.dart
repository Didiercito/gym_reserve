import '../../domain/entities/location_entity.dart';
import '../../domain/repository/location_repository.dart';

class GetAllLocations {
  final LocationRepository repository;

  GetAllLocations(this.repository);

  Future<List<LocationEntity>> call() async {
    return await repository.getAllLocations();
  }
}