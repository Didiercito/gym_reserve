import '../entities/location_entity.dart';
import '../repository/location_repository.dart';

class GetLocationDetailsUseCase {
  final LocationRepository repository;

  GetLocationDetailsUseCase(this.repository);

  Future<LocationEntity> call(String id, {String? date}) async {
    if (id.isEmpty) {
      throw Exception('Location ID cannot be empty');
    }
    return await repository.getLocationDetails(id, date: date);
  }
}