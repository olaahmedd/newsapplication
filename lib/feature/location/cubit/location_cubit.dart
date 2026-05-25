import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../repo/location_repo.dart';
import 'location_state.dart';

class LocationCubit extends Cubit<LocationState> {
  LocationCubit() : super(LocationInitial());

  static LocationCubit get(context) => BlocProvider.of<LocationCubit>(context);

  final Completer<GoogleMapController> controller =
  Completer<GoogleMapController>();
  GoogleMapController? mapController;
final searchController = TextEditingController();

  final Set<Marker> markers = {};

  Future<void> getCurrentLocation() async {
    final repo = LocationRepo();
    emit(LocationLoading());

    final result = await repo.getLocation();
    result.fold(
          (error) => emit(LocationFailure(error)),
          (position) {
        markers.clear();
        markers.add(
          Marker(
            markerId: const MarkerId('current_location'),
            position: LatLng(position.latitude, position.longitude),
          ),
        );
        emit(LocationSuccess(position));
      },
    );
  }

  void setMapController(GoogleMapController mapController) {
    if (!controller.isCompleted) {
      controller.complete(mapController);
    }
  }
}