import 'package:flutter/material.dart';
import '../../domain/entities/location_entity.dart';
import '../../domain/use-cases/get_all_locations.dart';

enum LocationsListStatus { initial, loading, loaded, error }

class LocationsListProvider with ChangeNotifier {
  final GetAllLocations getAllLocationsUseCase;

  LocationsListProvider({required this.getAllLocationsUseCase});

  LocationsListStatus _status = LocationsListStatus.initial;
  List<LocationEntity> _locations = [];
  String _errorMessage = '';

  LocationsListStatus get status => _status;
  List<LocationEntity> get locations => _locations;
  String get errorMessage => _errorMessage;

  Future<void> fetchLocations() async {
    if (_status == LocationsListStatus.loading) return;

    _status = LocationsListStatus.loading;
    _errorMessage = '';
    notifyListeners();

    try {

      final locationsList = await getAllLocationsUseCase();
      _locations = locationsList;
      _status = LocationsListStatus.loaded;
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      _status = LocationsListStatus.error;
    }
    notifyListeners();
  }
}