import 'package:figma_design_2/features/location_section/screen/location_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../common_widgets/custom_button.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_fonts.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int currentIndex = 0;

  final List<Map<String, String>> data = [
    {
      "image": "assets/images/onboarding page 1 images.png",
      "title": "Discover the world, one journey at a time.",
      "subtitle": "From hidden gems to iconic destinations, we make travel simple, inspiring, and unforgettable. Start your next adventure today.",
    },
    {
      "image": "assets/images/onboarding page 2 images.png",
      "title": "Explore new horizons, one step at a time.",
      "subtitle": "Every trip holds a story waiting to be lived. Let us guide you to experiences that inspire, connect, and last a lifetime.",
    },
    {
      "image": "assets/images/onboarding page 3 images.png",
      "title": "See the beauty, one journey at a time.",
      "subtitle": "Travel made simple and exciting—discover places you’ll love and moments you’ll never forget.",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.primaryColor,
              AppColors.seconderyColor,
            ],
          ),
        ),
        child: Stack(
          children: [

            //PAGE VIEW
            PageView.builder(
              controller: _controller,
              itemCount: data.length,
              onPageChanged: (index) {
                setState(() {
                  currentIndex = index;
                });
              },
              itemBuilder: (context, index) {
                return Column(
                  children: [

                    ClipRRect(
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(30),
                        bottomRight: Radius.circular(30),
                      ),
                      child: Image.asset(
                        data[index]["image"]!,
                        height: MediaQuery.of(context).size.height * 0.6,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),

                    const SizedBox(height: 40),

                    /// TEXT
                    Padding(
                      padding:   EdgeInsets.symmetric(horizontal: 25),
                      child: Column(
                        children: [
                          Text(
                              data[index]["title"]!,
                              textAlign: TextAlign.start,
                              style: TextFontStyle.textStyle32w600
                          ),
                          SizedBox(height: 15),
                          Text(
                              data[index]["subtitle"]!,
                              textAlign: TextAlign.start,
                              style:TextFontStyle.textStyle14w600.copyWith(fontWeight: FontWeight.w400)
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),

            Positioned(
              bottom: 120,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  data.length,
                      (dotIndex) => Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    height: 6,
                    width: currentIndex == dotIndex ? 18 : 6,
                    decoration: BoxDecoration(
                      color: currentIndex == dotIndex
                          ? AppColors.buttonColor
                          : Colors.white38,
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
              ),
            ),

            Positioned(
              bottom: 40,
              left: 25,
              right: 25,
              child:CustomButton(
                title: "Next",
                onTap: () {
                  if (currentIndex == data.length - 1) {
                    Get.offAll(LocationScreen());
                  } else {
                    _controller.nextPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                  }
                },
              ),

            ),
          ],
        ),
      ),
    );
  }
}