import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newsapp/feature/explor/view/widgets/explor_item.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_paddings.dart';
import '../../../core/widgets/list_shimmer.dart';
import '../cubit/news_cubit.dart';
import '../cubit/news_state.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:newsapp/feature/location/cubit/location_cubit.dart';
import 'package:newsapp/feature/location/cubit/location_state.dart';

class SearchView extends StatelessWidget {
  const SearchView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      
      create: (context) => LocationCubit()..getCurrentLocation(),
      child: Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: BlocBuilder<LocationCubit, LocationState>(
                  builder: (context, state) {
                    final cubit = LocationCubit.get(context);
                    return TextField(
                      controller: cubit.searchController,
                      decoration: InputDecoration(
                        hintText: 'Search for places...',
                        fillColor: Colors.grey.withValues(alpha: 0.2),
                        filled: true,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: BorderSide.none,
                        ),
                        prefixIcon: IconButton(
                          icon: const Icon(Icons.search),
                          onPressed: () {
                            final value = cubit.searchController.text;
                            if (value.isNotEmpty) {
                              
                            }
                          },
                        ),
                      ),
                    );
                  },
                ),
              ),

              
              Expanded(
                child: BlocConsumer<LocationCubit, LocationState>(
                  listener: (context, state) async {
                    
                    if (state is LocationSuccess) {
                      final cubit = LocationCubit.get(context);
                      final mapController = await cubit.controller.future;
                      
                      mapController.animateCamera(
                        CameraUpdate.newLatLngZoom(
                          LatLng(state.position.latitude, state.position.longitude),
                          15, 
                        ),
                      );
                    }
                  },
                  builder: (context, state) {
                    final cubit = LocationCubit.get(context);

                    
                    if (state is LocationLoading) {
                      return const Center(
                        child: CircularProgressIndicator(),
                      );
                    }

                    
                    if (state is LocationFailure) {
                      return Center(
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.location_off, size: 60, color: Colors.red),
                              const SizedBox(height: 12),
                              Text(
                                state.message, 
                                textAlign:TextAlign.center,
                                style: const TextStyle(color: Colors.red, fontSize: 14),
                              ),
                              const SizedBox(height: 12),
                              ElevatedButton(
                                onPressed: () => cubit.getCurrentLocation(),
                                child: const Text('Retry'),
                              ),
                            ],
                          ),
                        ),
                      );
                    }

                    
                    LatLng initialPosition = const LatLng(30.5877, 31.5019); 

                    if (state is LocationSuccess) {
                      initialPosition = LatLng(state.position.latitude, state.position.longitude);
                    }

                    return GoogleMap(
                      initialCameraPosition: CameraPosition(
                        target: initialPosition,
                        zoom: 12,
                      ),
                      mapType: MapType.normal,
                      myLocationEnabled: true,
                      myLocationButtonEnabled: true,
                      
                      markers: cubit.markers, 
                      onMapCreated: (GoogleMapController controller) {
                        
                        cubit.setMapController(controller);
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}