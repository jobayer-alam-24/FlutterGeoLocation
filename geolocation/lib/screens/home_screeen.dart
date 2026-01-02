import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

class HomeScreeen extends StatelessWidget {
  const HomeScreeen({super.key});

  Future<void> GetCurrentLocation() async
  {
    final isGranted = await _isLocationPermissionGranted();
    if(isGranted)
      {
        final isServiceEnabled = await _isGPSserviceEnabled();
        if(isServiceEnabled)
          {
            Position position = await Geolocator.getCurrentPosition();
            print(position);
          }
          else
            {
              Geolocator.openLocationSettings();
            }
      }
    else
      {
        final result = await _requestLocationPermission();
        if(result)
          {
            await GetCurrentLocation();
          }
        else
          {
            Geolocator.openAppSettings();
          }
      }
  }

  Future<bool> _requestLocationPermission() async
  {
    LocationPermission permission = await Geolocator.requestPermission();
    if(permission == LocationPermission.always || permission == LocationPermission.whileInUse)
      {
        return true;
      }
    else {
      return false;
    }
  }
  Future<bool> _isLocationPermissionGranted() async
  {
    LocationPermission permission = await Geolocator.checkPermission();
    if(permission == LocationPermission.always || permission == LocationPermission.whileInUse)
    {
      return true;
    }
    else {
      return false;
    }
  }
  Future<bool> _isGPSserviceEnabled() async
  {
    return await Geolocator.isLocationServiceEnabled();
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: ElevatedButton(onPressed: GetCurrentLocation, child: Text("GET LOCATION")),),
    );
  }

}
