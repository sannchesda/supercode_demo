import 'dart:developer';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';

class EditUserInfoController extends GetxController {
  // Form controllers
  final name_controller = TextEditingController();
  final email_controller = TextEditingController();
  final phone_controller = TextEditingController();
  final gender_controller = TextEditingController();
  final instagram_controller = TextEditingController();
  final blog_controller = TextEditingController();

  // Observable variables
  var is_loading = false.obs;
  var portfolio_file = Rx<File?>(null);
  var portfolio_file_name = ''.obs;

  // Form validation
  final form_key = GlobalKey<FormState>();

  @override
  void onInit() {
    super.onInit();
    _loadExistingData();
  }

  @override
  void onClose() {
    name_controller.dispose();
    email_controller.dispose();
    phone_controller.dispose();
    gender_controller.dispose();
    instagram_controller.dispose();
    blog_controller.dispose();
    super.onClose();
  }

  void _loadExistingData() {
    // Load existing user data from previous controller or storage
    name_controller.text = 'asdf123';
    email_controller.text = 'asdf123@naver.com';
    phone_controller.text = '010-1234-5678';
    gender_controller.text = '장남신';
    instagram_controller.text = 'ffboto_sa';
    blog_controller.text = 'https://www.naver.com/';
    portfolio_file_name.value = '포트폴리오.pdf';
  }

  // Form validation methods
  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return '이메일을 입력해주세요';
    }
    if (!GetUtils.isEmail(value)) {
      return '올바른 이메일 형식을 입력해주세요';
    }
    return null;
  }

  String? validatePhone(String? value) {
    if (value == null || value.isEmpty) {
      return '휴대폰 번호를 입력해주세요';
    }
    if (!RegExp(r'^010-\d{4}-\d{4}$').hasMatch(value)) {
      return '올바른 휴대폰 번호 형식을 입력해주세요 (010-0000-0000)';
    }
    return null;
  }

  String? validateRequired(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return '$fieldName를 입력해주세요';
    }
    return null;
  }

  // Handle phone number change button
  void changePhoneNumber() {
    Get.snackbar(
      '변경하기',
      '휴대폰 번호 변경 기능을 실행합니다.',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  // Handle portfolio file upload
  Future<void> uploadPortfolio() async {
    try {
      // Check storage permission with enhanced Android handling
      bool hasPermission = await _requestFileAccessPermission();

      if (!hasPermission) {
        log("Permission not granted");
        Get.snackbar(
          '권한 필요',
          '파일 접근 권한이 필요합니다.',
          snackPosition: SnackPosition.BOTTOM,
        );
        return;
      }

      is_loading.value = true;

      // Simulate file picker - in real app would use file_picker package
      await Future.delayed(const Duration(seconds: 1));
      portfolio_file_name.value = 'new_portfolio.pdf';

      log("File selected: ${portfolio_file_name.value}");
      Get.snackbar(
        '성공',
        '포트폴리오가 업로드되었습니다.',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      log("Upload error: $e");
      Get.snackbar(
        '오류',
        '파일 업로드 중 오류가 발생했습니다.',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      is_loading.value = false;
    }
  }

  // Enhanced file access permission handling
  Future<bool> _requestFileAccessPermission() async {
    if (GetPlatform.isAndroid) {
      return await _requestAndroidFilePermission();
    } else if (GetPlatform.isIOS) {
      return await _requestIOSFilePermission();
    }
    return true; // For other platforms
  }

  // Android-specific file permission handling
  Future<bool> _requestAndroidFilePermission() async {
    // Strategy 1: Try photos permission for media files (Android 13+)
    var photos_status = await Permission.photos.status;
    log('Photos permission status: $photos_status');

    if (photos_status.isGranted) {
      return true;
    }

    if (photos_status.isDenied) {
      photos_status = await Permission.photos.request();
      log('Photos permission after request: $photos_status');

      if (photos_status.isGranted) {
        return true;
      }
    }

    // Strategy 2: Try storage permission (older Android versions)
    var storage_status = await Permission.storage.status;
    log('Storage permission status: $storage_status');

    if (storage_status.isGranted) {
      return true;
    }

    if (storage_status.isDenied) {
      storage_status = await Permission.storage.request();
      log('Storage permission after request: $storage_status');

      if (storage_status.isGranted) {
        return true;
      }
    }

    // Check if any permission is permanently denied
    if (photos_status.isPermanentlyDenied ||
        storage_status.isPermanentlyDenied) {
      _showPermissionDeniedDialog();
      return false;
    }

    return false;
  }

  // iOS-specific file permission handling
  Future<bool> _requestIOSFilePermission() async {
    var status = await Permission.photos.status;
    log('iOS Photos permission status: $status');

    if (status.isDenied) {
      status = await Permission.photos.request();
      log('iOS Photos permission after request: $status');
    }

    if (status.isPermanentlyDenied) {
      _showPermissionDeniedDialog();
      return false;
    }

    return status.isGranted;
  }

  // Show permission denied dialog with settings option
  void _showPermissionDeniedDialog() {
    Get.snackbar(
      '권한 필요',
      '설정에서 파일 접근 권한을 허용해주세요.',
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 5),
      mainButton: TextButton(
        onPressed: () => openAppSettings(),
        child: const Text('설정으로 이동', style: TextStyle(color: Colors.white)),
      ),
    );
  }

  // Save user information
  Future<void> saveUserInfo() async {
    if (!form_key.currentState!.validate()) {
      return;
    }

    try {
      is_loading.value = true;

      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));

      Get.snackbar(
        '성공',
        '정보가 성공적으로 저장되었습니다.',
        snackPosition: SnackPosition.BOTTOM,
      );

      // Navigate back
      Get.back();
    } catch (e) {
      Get.snackbar(
        '오류',
        '정보 저장 중 오류가 발생했습니다.',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      is_loading.value = false;
    }
  }
}
