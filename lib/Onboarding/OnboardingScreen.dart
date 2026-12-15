import 'package:cleaning_customer_app/Onboarding/OnboardingControlelr.dart';
import 'package:cleaning_customer_app/Onboarding/ReusableWidget/OnboardingButton.dart';
import 'package:cleaning_customer_app/Resources/Colors.dart';
import 'package:cleaning_customer_app/Resources/TextString.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../Resources/ImageString.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final OnboardingController controller = Get.put(OnboardingController());

  late final List<Map<String, String>> onboardingData = [
    {
      'tag': TextString.tagOne,
      'subTitle': TextString.subTitleOne,
      'title': TextString.titleOne,
      'description': TextString.descOne,
      'image': ImageString.picOne,
    },
    {
      'tag': TextString.tagTwo,
      'subTitle': TextString.subTitleTwo,
      'title': TextString.titleTwo,
      'description': TextString.descTwo,
      'image': ImageString.picTwo,
    },
    {
      'tag': TextString.tagThree,
      'subTitle': TextString.subTitleThree,
      'title': TextString.titleThree,
      'description': TextString.descThree,
      'image': ImageString.picThree,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final bool isTablet = MediaQuery.of(context).size.width >= 600;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.backgroundOfScreenColor,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: isTablet ? 550 : double.infinity,
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: isTablet ? 32.0 : 20.0,
                vertical: 16.0,
              ),
              child: Column(
                children: [
                  Expanded(
                    child: PageView.builder(
                      controller: controller.pageController,
                      itemCount: onboardingData.length,
                      onPageChanged: controller.updatePageIndicator,
                      itemBuilder: (context, index) {
                        final data = onboardingData[index];
                        return SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 12),
                              Center(
                                child: SizedBox(
                                  height: isTablet ? 450 : 400,
                                  child: Image.asset(
                                    data['image']!,
                                    fit: BoxFit.contain,
                                    errorBuilder: (context, error, stackTrace) =>
                                        Center(
                                          child: Icon(
                                            Icons.cleaning_services_rounded,
                                            size: 120,
                                            color: AppColors.primaryColor
                                                .withValues(alpha: 0.4),
                                          ),
                                        ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 24),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.fieldColors,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  data['tag']!,
                                  style: textTheme.headlineSmall?.copyWith(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.primaryColor,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                data['subTitle']!,
                                style: textTheme.headlineSmall?.copyWith(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.primaryColor,
                                  letterSpacing: 0.6,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                data['title']!,
                                style: textTheme.headlineLarge?.copyWith(
                                  fontSize: isTablet ? 26 : 23,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.blackColor,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                data['description']!,
                                style: textTheme.titleLarge?.copyWith(
                                  fontSize: isTablet ? 15 : 13.5,
                                  color: AppColors.secondaryColor,
                                  height: 1.45,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16.0),
                    child: Column(
                      children: [
                        Obx(
                              () => Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(
                              onboardingData.length,
                                  (index) => AnimatedContainer(
                                duration: const Duration(milliseconds: 300),
                                margin:
                                const EdgeInsets.symmetric(horizontal: 4),
                                height: 6,
                                width:
                                controller.currentIndex.value == index ? 22 : 6,
                                decoration: BoxDecoration(
                                  color: controller.currentIndex.value == index
                                      ? AppColors.primaryColor
                                      : AppColors.fieldColors,
                                  borderRadius: BorderRadius.circular(3),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        Obx(
                              () => OnboardingButtonWidget(
                            text: controller.currentIndex.value ==
                                onboardingData.length - 1
                                ? TextString.getStartedButton
                                : TextString.nextButton,
                            isTablet: isTablet,
                            onPressed: () =>
                                controller.handleNextButton(context),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}