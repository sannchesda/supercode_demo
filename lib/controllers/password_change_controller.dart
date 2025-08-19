import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PasswordChangeController extends GetxController {
  // Form controllers
  final current_password_controller = TextEditingController();
  final new_password_controller = TextEditingController();
  final confirm_password_controller = TextEditingController();

  // Observable variables
  var is_loading = false.obs;
  var is_current_password_visible = false.obs;
  var is_new_password_visible = false.obs;
  var is_confirm_password_visible = false.obs;

  // Form validation
  final form_key = GlobalKey<FormState>();

  @override
  void onClose() {
    current_password_controller.dispose();
    new_password_controller.dispose();
    confirm_password_controller.dispose();
    super.onClose();
  }

  // Toggle password visibility
  void toggleCurrentPasswordVisibility() {
    is_current_password_visible.value = !is_current_password_visible.value;
  }

  void toggleNewPasswordVisibility() {
    is_new_password_visible.value = !is_new_password_visible.value;
  }

  void toggleConfirmPasswordVisibility() {
    is_confirm_password_visible.value = !is_confirm_password_visible.value;
  }

  // Form validation methods
  String? validateCurrentPassword(String? value) {
    if (value == null || value.isEmpty) {
      return '기존 비밀번호를 입력해주세요';
    }
    if (value.length < 8) {
      return '비밀번호는 8자 이상이어야 합니다';
    }
    return null;
  }

  String? validateNewPassword(String? value) {
    if (value == null || value.isEmpty) {
      return '새 비밀번호를 입력해주세요';
    }
    if (value.length < 8) {
      return '비밀번호는 8자 이상이어야 합니다';
    }
    if (!RegExp(
      r'^(?=.*[a-zA-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]',
    ).hasMatch(value)) {
      return '비밀번호는 영문, 숫자, 특수문자를 포함해야 합니다';
    }
    return null;
  }

  String? validateConfirmPassword(String? value) {
    if (value == null || value.isEmpty) {
      return '비밀번호 확인을 입력해주세요';
    }
    if (value != new_password_controller.text) {
      return '새 비밀번호와 일치하지 않습니다';
    }
    return null;
  }

  // Change password
  Future<void> changePassword() async {
    if (!form_key.currentState!.validate()) {
      return;
    }

    try {
      is_loading.value = true;

      // Simulate API call for password change
      await Future.delayed(const Duration(seconds: 2));

      // Clear form
      current_password_controller.clear();
      new_password_controller.clear();
      confirm_password_controller.clear();

      // Navigate back
      Get.back();
    } catch (e) {
      Get.snackbar(
        '오류',
        '비밀번호 변경 중 오류가 발생했습니다.',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      is_loading.value = false;
    }
  }
}
