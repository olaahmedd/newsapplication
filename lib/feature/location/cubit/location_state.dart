import 'package:geolocator/geolocator.dart';

sealed class LocationState {}

final class LocationInitial extends LocationState {}

final class LocationLoading extends LocationState {}

final class LocationSuccess extends LocationState {
  final Position position;
  LocationSuccess(this.position);
}

final class LocationFailure extends LocationState {
  final String message;
  LocationFailure(this.message);
}