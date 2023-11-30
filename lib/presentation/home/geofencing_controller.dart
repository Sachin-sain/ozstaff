import 'dart:async';

import 'package:geofence_service/geofence_service.dart';
import 'package:get/get.dart';
import 'package:ozstaff/datasource/remote/models/response/weekly_shift_response.dart';

class GeofenceServiceController extends GetxController {
  final _activityStreamController = StreamController<Activity>();
  final _geofenceStreamController = StreamController<Geofence>();
  // Create a [GeofenceService] instance and set options.
  final _geofenceService = GeofenceService.instance.setup(
      interval: 5000,
      accuracy: 100,
      loiteringDelayMs: 60000,
      statusChangeDelayMs: 10000,
      useActivityRecognition: true,
      allowMockLocations: false,
      printDevLog: false,
      geofenceRadiusSortType: GeofenceRadiusSortType.DESC);
  setup(WeeklyShift shift) {
    _geofenceService.addGeofenceStatusChangeListener(_onGeofenceStatusChanged);
    _geofenceService.addLocationChangeListener(_onLocationChanged);
    _geofenceService.addLocationServicesStatusChangeListener(
        _onLocationServicesStatusChanged);
    _geofenceService.addActivityChangeListener(_onActivityChanged);
    _geofenceService.addStreamErrorListener(_onError);
    _geofenceService.start(getFence(shift)).catchError(_onError);
  }

  getFence(WeeklyShift shift) {
    final siteLatitude = shift.siteLatitude ?? '';
    final siteLongitude = shift.siteLongitude ?? '';
    if (siteLatitude.isNotEmpty && siteLongitude.isNotEmpty) {
      double latitude = double.parse(siteLatitude);
      double longitude = double.parse(siteLongitude);
      // Create a [Geofence] list.

      final _geofenceList = <Geofence>[
        Geofence(
          id: '${shift.id}',
          latitude: latitude,
          longitude: longitude,
          radius: [
            GeofenceRadius(id: 'radius_100m', length: 100),
            // GeofenceRadius(id: 'radius_25m', length: 25),
            // GeofenceRadius(id: 'radius_250m', length: 250),
            // GeofenceRadius(id: 'radius_200m', length: 200),
          ],
        ),
        // Geofence(
        //   id: 'place_2',
        //   latitude: 35.104971,
        //   longitude: 129.034851,
        //   radius: [
        //     GeofenceRadius(id: 'radius_25m', length: 25),
        //     GeofenceRadius(id: 'radius_100m', length: 100),
        //     GeofenceRadius(id: 'radius_200m', length: 200),
        //   ],
        // ),
      ];
      return _geofenceList;
    }
    return [];
  }

  // This function is to be called when the geofence status is changed.
  Future<void> _onGeofenceStatusChanged(
      Geofence geofence,
      GeofenceRadius geofenceRadius,
      GeofenceStatus geofenceStatus,
      Location location) async {
    print('geofence: ${geofence.toJson()}');
    print('geofenceRadius: ${geofenceRadius.toJson()}');
    print('geofenceStatus: ${geofenceStatus.toString()}');
    _geofenceStreamController.sink.add(geofence);
  }

// This function is to be called when the activity has changed.
  void _onActivityChanged(Activity prevActivity, Activity currActivity) {
    print('prevActivity: ${prevActivity.toJson()}');
    print('currActivity: ${currActivity.toJson()}');
    _activityStreamController.sink.add(currActivity);
  }

// This function is to be called when the location has changed.
  void _onLocationChanged(Location location) {
    print('location: ${location.toJson()}');
  }

// This function is to be called when a location services status change occurs
// since the service was started.
  void _onLocationServicesStatusChanged(bool status) {
    print('isLocationServicesEnabled: $status');
  }

// This function is used to handle errors that occur in the service.
  void _onError(error) {
    final errorCode = getErrorCodesFromError(error);
    if (errorCode == null) {
      print('Undefined error: $error');
      return;
    }

    print('ErrorCode: $errorCode');
  }

  void clearGeoFence() {
//     _geofenceService.addGeofence(Object);
// _geofenceService.addGeofenceList(List);
// _geofenceService.removeGeofence(Object);
// _geofenceService.removeGeofenceList(List);
// _geofenceService.removeGeofenceById(String);
    _geofenceService.clearGeofenceList();
  }

  removeFenceById(String id) {
    _geofenceService.removeGeofenceById(id);
  }

  clearSetup() {
    GeofenceService.instance.stop();
    _geofenceService
        .removeGeofenceStatusChangeListener(_onGeofenceStatusChanged);
    _geofenceService.removeLocationChangeListener(_onLocationChanged);
    _geofenceService.removeLocationServicesStatusChangeListener(
        _onLocationServicesStatusChanged);
    _geofenceService.removeActivityChangeListener(_onActivityChanged);
    _geofenceService.removeStreamErrorListener(_onError);
    _geofenceService.clearAllListeners();
    _geofenceService.stop();
  }
}
