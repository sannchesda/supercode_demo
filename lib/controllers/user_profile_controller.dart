import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';

class UserProfileController extends GetxController {
  // Observable variables for user profile data
  var user_name = 'asdf123'.obs;
  var user_email = 'asdf123@naver.com'.obs;
  var user_phone = '010-1234-5678'.obs;
  var user_gender = '장남신'.obs;
  var instagram_id = 'ffboto_sa'.obs;
  var blog_url = 'https://www.naver.com/'.obs;
  var portfolio_file = Rx<File?>(null);

  // UI state
  var is_loading = false.obs;

  @override
  void onInit() {
    super.onInit();
    _loadUserData();
  }

  void _loadUserData() {
    // Load user data from storage or API
    // This is sample data matching the screenshots
  }

  // Handle file upload for portfolio
  Future<void> uploadPortfolio() async {
    try {
      // Check storage permission with enhanced Android handling
      bool hasPermission = await _requestFileAccessPermission();

      if (!hasPermission) {
        Get.snackbar(
          '권한 필요',
          '파일 접근 권한이 필요합니다.',
          snackPosition: SnackPosition.BOTTOM,
        );
        return;
      }

      // File picker implementation would go here
      Get.snackbar(
        '성공',
        '포트폴리오가 업로드되었습니다.',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      Get.snackbar(
        '오류',
        '파일 업로드 중 오류가 발생했습니다.',
        snackPosition: SnackPosition.BOTTOM,
      );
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

    if (photos_status.isGranted) {
      return true;
    }

    if (photos_status.isDenied) {
      photos_status = await Permission.photos.request();

      if (photos_status.isGranted) {
        return true;
      }
    }

    // Strategy 2: Try storage permission (older Android versions)
    var storage_status = await Permission.storage.status;

    if (storage_status.isGranted) {
      return true;
    }

    if (storage_status.isDenied) {
      storage_status = await Permission.storage.request();

      if (storage_status.isGranted) {
        return true;
      }
    }

    // Check if any permission is permanently denied
    if (photos_status.isPermanentlyDenied ||
        storage_status.isPermanentlyDenied) {
      _showFilePermissionDeniedDialog();
      return false;
    }

    return false;
  }

  // iOS-specific file permission handling
  Future<bool> _requestIOSFilePermission() async {
    var status = await Permission.photos.status;

    if (status.isDenied) {
      status = await Permission.photos.request();
    }

    if (status.isPermanentlyDenied) {
      _showFilePermissionDeniedDialog();
      return false;
    }

    return status.isGranted;
  }

  // Show file permission denied dialog with settings option
  void _showFilePermissionDeniedDialog() {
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
}
