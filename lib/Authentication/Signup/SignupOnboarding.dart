import 'package:cleaning_customer_app/Authentication/AuthenticationController.dart';
import 'package:cleaning_customer_app/Authentication/ReusableWidget/AuthButton.dart';
import 'package:cleaning_customer_app/Resources/Colors.dart';
import 'package:cleaning_customer_app/Resources/ImageString.dart';
import 'package:cleaning_customer_app/Resources/Routes.dart';
import 'package:cleaning_customer_app/Resources/TextString.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';


class SignupOnboarding extends StatefulWidget {
  const SignupOnboarding({super.key});

  @override
  State<SignupOnboarding> createState() => _SignupOnboardingState();
}

class _SignupOnboardingState extends State<SignupOnboarding> {
  final AuthenticationController controller = Get.put(AuthenticationController());

  @override
  Widget build(BuildContext context) {
    final bool isTablet = MediaQuery.of(context).size.width >= 600;

    return Scaffold(
      backgroundColor: AppColors.backgroundOfScreenColor,
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: isTablet ? 500 : double.infinity,
          ),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  height: isTablet ? 280 : 240,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.fieldColors,
                  ),
                  child: ClipRRect(
                    child: Image.asset(
                      ImageString.LoginPicSecond,
                      fit: BoxFit.cover,
                      width: double.infinity,
                      errorBuilder: (context, error, stackTrace) => const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.error, color: Colors.red),
                        ],
                      ),
                    ),
                  ),
                ),

                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: isTablet ? 32.0 : 24.0,
                    vertical: 28.0,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.fieldColors,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.blackColor.withValues(alpha: 0.06),
                              blurRadius: 6,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Text(
                          TextString.signupOnboardingStep,
                          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            color: AppColors.primaryColor,
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
                          ),
                        ),
                      ),

                      const SizedBox(height: 18),
                      Text(
                        TextString.signupOnboardingTitle,
                        style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                          fontSize: isTablet ? 28 : 24,
                        ),
                      ),

                      const SizedBox(height: 8),
                      Text(
                        TextString.signupOnboardingSubtitle,
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),

                      const SizedBox(height: 28),
                      Center(
                        child: AuthButton(
                          text: TextString.createAccountButton,
                          isTablet: isTablet,
                          onPressed: () {
                            context.push(Routes.signupMainScreen);
                          },
                        ),
                      ),

                      const SizedBox(height: 16),
                      Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              TextString.alreadyHaveAccount,
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            GestureDetector(
                              onTap: () {
                                context.push(Routes.login);
                              },
                              child: Text(
                                TextString.loginLink,
                                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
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
    );
  }
}