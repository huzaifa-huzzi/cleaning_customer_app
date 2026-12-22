import 'package:get/get.dart';
import 'package:flutter/material.dart';

class AuthenticationController extends GetxController {
  final GlobalKey<FormState> loginFormKey = GlobalKey<FormState>();

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  final GlobalKey<FormState> signupFormKey = GlobalKey<FormState>();
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController signupEmailController = TextEditingController();
  final TextEditingController signupPasswordController = TextEditingController();

  final RxBool isSignupPasswordHidden = true.obs;
  final RxBool agreeToTerms = false.obs;

  void toggleSignupPasswordVisibility() {
    isSignupPasswordHidden.value = !isSignupPasswordHidden.value;
  }

  final RxBool isPasswordHidden = true.obs;
  final RxBool rememberMe = false.obs;
  final RxBool isConfirmPasswordHidden = true.obs;

  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordHidden.value = !isConfirmPasswordHidden.value;
  }

  final List<TextEditingController> otpControllers = List.generate(
    6,
        (_) => TextEditingController(),
  );
  final List<FocusNode> otpFocusNodes = List.generate(
    6,
        (_) => FocusNode(),
  );

  final TextEditingController forgotPasswordEmailController = TextEditingController();
  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    emailController.dispose();
    passwordController.dispose();
    fullNameController.dispose();
    signupEmailController.dispose();
    signupPasswordController.dispose();
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    forgotPasswordEmailController.dispose();
    for (final c in otpControllers) {
      c.dispose();
    }
    for (final f in otpFocusNodes) {
      f.dispose();
    }
    super.onClose();
  }
}