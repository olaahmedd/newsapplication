import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


import '../../feature/weather/data/model/weather_model.dart';
import '../utils/app_assets.dart';
import '../utils/app_colors.dart';
import '../utils/app_style.dart';


class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key, required this.weather});
  final WeatherModel weather;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w), 
      color: AppColors.lavender,
      child: Row(
        children: [
          
          Expanded(
            flex: 2, 
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 18.h),
                Text('Good Morning, \nOla', style: AppStyle.regular14),
                Text('25 May 2026', style: AppStyle.semiBold18),
                SizedBox(height: 10.h),
              ],
            ),
          ),
          
         
          Expanded(
            flex: 3, 
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end, 
              children: [
                Image.asset(
                  'assets/images/sunny.png', 
                  height: 24.h,
                  width: 24.w,
                  errorBuilder: (context, error, stackTrace) => 
                      Icon(Icons.wb_sunny, color: Colors.orange), 
                ),
                SizedBox(width: 8.w),
                Flexible( 
                  child: Text(
                    '${weather.weather?[0].description ?? ""}  ${weather.main?.temp?.toInt() ?? 0}°C',
                    style: AppStyle.bold14,
                    overflow: TextOverflow.ellipsis, 
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}