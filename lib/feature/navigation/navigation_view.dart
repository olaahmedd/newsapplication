import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/utils/app_assets.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_style.dart';
import 'package:newsapp/feature/bookmark/bookmark_view.dart';
import 'package:newsapp/feature/explor/view/explor_view.dart';
import 'package:newsapp/feature/home/view/home_view.dart';
import 'package:newsapp/feature/weather/view/weather_view.dart';

class NavigationView extends StatefulWidget {
  const NavigationView({super.key});

  @override
  State<NavigationView> createState() => _NavigationViewState();
}

class _NavigationViewState extends State<NavigationView> {
  int selectedIndex = 0;

  // قائمة الصفحات
  final List<Widget> views = const [
    Center(child: HomeView()),      
    Center(child: ExplorView()),    
    Center(child: BookmarkView()), 
    Center(child: WeatherView())    
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: views[selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.grey,
        currentIndex: selectedIndex,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        
        showSelectedLabels: false,
        showUnselectedLabels: false,
        items: [
          BottomNavigationBarItem(
            label: 'Home',
            icon: CustomNavIcon(
              asset: Assets.assetsImagesIconsVector2,
              isSelected: selectedIndex == 0,
              text: 'Home',
            ),
          ),
          BottomNavigationBarItem(
            label: 'Explore',
            icon: CustomNavIcon(
              asset: Assets.assetsImagesIconsVector1,
              isSelected: selectedIndex == 1,
              text: 'Explore',
            ),
          ),
          BottomNavigationBarItem(
            label: 'Bookmark',
            icon: CustomNavIcon(
              asset: Assets.assetsImagesIconsBookmark,
              isSelected: selectedIndex == 2,
              text: 'Bookmark',
            ),
          ),
          BottomNavigationBarItem(
            label: 'Profile',
            icon: CustomNavIcon(
              asset: Assets.assetsImagesIconsProfile,
              isSelected: selectedIndex == 3,
              text: 'Profile',
            ),
          ),
        ],
      ),
    );
  }
}

class CustomNavIcon extends StatelessWidget {
  final String asset;
  final bool isSelected;
  final String text;

  const CustomNavIcon({
    super.key,
    required this.asset,
    required this.isSelected,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
   
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
      decoration: isSelected
          ? BoxDecoration(
              color: Colors.black, 
              borderRadius: BorderRadius.circular(24.r),
            )
          : null,
      child: Row(
        mainAxisSize: MainAxisSize.min, 
        children: [
          Image.asset(
            asset,
            color: isSelected ? Colors.white : Colors.black,
            width: 20.w, 
            height: 20.h,
           
            errorBuilder: (context, error, stackTrace) {
              return Icon(
                Icons.broken_image_outlined,
                size: 20.w,
                color: isSelected ? Colors.white : Colors.black,
              );
            },
          ),
          if (isSelected) ...[
            SizedBox(width: 6.w),
            Flexible( 
              child: Text(
                text,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w600,
                ),
                overflow: TextOverflow.ellipsis, 
                maxLines: 1,
              ),
            ),
          ],
        ],
      ),
    );
  }
}