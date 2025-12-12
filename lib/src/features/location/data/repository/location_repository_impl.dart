import '../../../../core/error/exception.dart';
import '../../domain/entities/location_entity.dart';
import '../../domain/repository/location_repository.dart';
import '../datasource/location_remote_datasource.dart';

class LocationRepositoryImpl implements LocationRepository {
  final LocationRemoteDataSource remoteDataSource;

  LocationRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<LocationEntity>> getAllLocations() async {
    try {
      final locationModels = await remoteDataSource.getAllLocations();
      return locationModels;
    } on ServerException catch (e) {
      throw Exception(e.message);
    } catch (e) {
      throw Exception('Error de conexión. Inténtalo de nuevo.');
    }
  }

  @override
  Future<LocationEntity> getLocationDetails(String id, {String? date}) async {
    try {
      final locationModel = await remoteDataSource.getLocationDetails(id, date: date);
      return locationModel;
    } on ServerException catch (e) {
      throw Exception(e.message);
    } catch (e) {
      throw Exception('Error de conexión. Inténtalo de nuevo.');
    }
  }
}