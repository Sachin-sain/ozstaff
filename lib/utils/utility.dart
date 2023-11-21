import 'package:flutter/material.dart';
import 'package:map_launcher/map_launcher.dart';
import 'package:ozstaff/utils/extensions.dart';
import 'package:ozstaff/widgets/snackbar.dart';

class DirectionLauncher {
  static Future<void> openMap(
      Coords toCoordination, String title, BuildContext context) async {
    final googleMapAvailable =
        await MapLauncher.isMapAvailable(MapType.google) ?? false;
    final appleMapAvailable =
        await MapLauncher.isMapAvailable(MapType.google) ?? false;
    if (googleMapAvailable) {
      await MapLauncher.showMarker(
        mapType: MapType.google,
        coords: toCoordination,
        title: title,
      );
    } else if (appleMapAvailable) {
      await MapLauncher.showMarker(
        mapType: MapType.google,
        coords: toCoordination,
        title: title,
      );
    } else {
      if (context.mounted) {
        CommonAlert.showAlert(
          context: context,
          message: 'Map app not installed',
        );
      }
    }
  }
}

enum ShiftActionType { clockIn, clockOut }
