import 'package:figma_design_2/common_widgets/custom_button.dart';
import 'package:figma_design_2/constants/app_colors.dart';
import 'package:figma_design_2/constants/app_fonts.dart';
import 'package:figma_design_2/constants/app_image.dart';
import 'package:figma_design_2/features/location_section/controller/controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../home/screen/home.dart';

class LocationScreen extends StatefulWidget {
  const LocationScreen({super.key});

  @override
  State<LocationScreen> createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {

  final LocationController controller = Get.put(LocationController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.seconderyColor, AppColors.primaryColor],
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 20),
            Center(
              child: Text(
                textAlign: TextAlign.center,
                'Welcome ! your Smart \nTravel Alarm',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            SizedBox(height: 8),
            Center(
              child: Text(
                textAlign: TextAlign.center,
                'Stay on schedule and enjoy every\n moment of your journey.',
                style: TextStyle(color: Colors.white70),
              ),
            ),
            SizedBox(height: 20),
            Image.asset(AppImages.locationPageImage),
            SizedBox(height: 100),

            Obx(() => SizedBox(
              width: 300,
              child: Text(
                controller.location.value.isNotEmpty
                    ? controller.location.value
                    : "Please select the location",
                style: TextFontStyle.textStyle18w600,
                maxLines: 2,
              ),
            )),

            SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomButton(
                  title: "Use Current Location",
                  onTap: () {
                    controller.getCurrentLocation();
                  },
                  suffix: Icon(Icons.location_on_outlined, color: Colors.white),
                  backgroundColor: Colors.transparent,
                ),
              ],
            ),

            const SizedBox(height: 20),

            CustomButton(
              title: 'Home',
              onTap: () {
                Get.to(HomeScreen());
              },
            ),
          ],
        ),
      ),
    );
  }
}