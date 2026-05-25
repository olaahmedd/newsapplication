import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import'package:newsapp/core/widgets/custom_elevated_botton.dart';
import '../../../core/utils/app_assets.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_router.dart';

import '../../../core/widgets/custom_svg.dart';
import '../cubit/location_cubit.dart';
import '../cubit/location_state.dart';

late double lat;
late double lon;

class LocationView extends StatelessWidget {
  const LocationView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LocationCubit()..getCurrentLocation(),
      child: Scaffold(
        body: Stack(
          children: [
            BlocBuilder<LocationCubit, LocationState>(
              builder: (context, state) {
                if (state is LocationLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is LocationFailure) {
                  return Center(child: Text(state.message));
                } else if (state is LocationSuccess) {
                  lat = state.position.latitude;
                  lon = state.position.longitude;
                  return SizedBox.expand(
                    child: GoogleMap(
                      initialCameraPosition: CameraPosition(
                        target: LatLng(
                          state.position.latitude,
                          state.position.longitude,
                        ),
                        zoom: 15,
                      ),
                      myLocationEnabled: true,
                      myLocationButtonEnabled: true,
                      markers: LocationCubit.get(context).markers,
                      onMapCreated: (controller) {
                        LocationCubit.get(context).setMapController(controller);
                      },
                    ),
                  );
                } else {
                  return const SizedBox();
                }
              },
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20.0,
                    vertical: 50,
                  ),
                  child: TextField(
                    textInputAction: TextInputAction.done,
                    onSubmitted: (value) {},
                    decoration: InputDecoration(
                      fillColor: AppColors.gray.withValues(alpha: 0.4),
                      filled: true,
                      prefixIcon: IconButton(
                        onPressed: () {},
                        icon: CustomSvg(
                          icon: Assets.assetsImagesIconsSearch,
                        ),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: const BorderRadius.all(
                          Radius.circular(15),
                        ),
                        borderSide: BorderSide(
                          color: AppColors.blue,
                          width: 2,
                        ),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: CustomElevatedButton(
                    text: 'Get Started',
                    onPressed: () {
                      GoRouter.of(context).go(AppRouter.navigationViwe);
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}