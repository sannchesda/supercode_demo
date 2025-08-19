import 'dart:developer';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

class HomeController extends GetxController {
  final ImagePicker _picker = ImagePicker();

  // Observable variables
  var profile_image = Rx<File?>(null);
  var is_loading = false.obs;

  // User data
  var user_name = '홍길동님'.obs;
  var total_campaigns = 0.obs;
  var active_campaigns = 0.obs;
  var completed_campaigns = 0.obs;

  @override
  void onInit() {
    super.onInit();
    _initializeData();
  }

  void _initializeData() {
    // Initialize with sample data
    total_campaigns.value = 5;
    active_campaigns.value = 3;
    completed_campaigns.value = 2;
  }

  // Camera permission handler
  Future<bool> _requestCameraPermission() async {
    var status = await Permission.camera.status;
    if (status.isDenied) {
      status = await Permission.camera.request();
    }

    // Handle iOS specific permission states
    if (GetPlatform.isIOS && status.isPermanentlyDenied) {
      Get.snackbar(
        '권한 필요',
        '설정에서 카메라 접근 권한을 허용해주세요.',
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 3),
        mainButton: TextButton(
          onPressed: () => openAppSettings(),
          child: const Text('설정으로 이동', style: TextStyle(color: Colors.white)),
        ),
      );
      return false;
    }

    return status.isGranted;
  }

  // Gallery permission handler
  Future<bool> _requestGalleryPermission() async {
    if (GetPlatform.isAndroid) {
      return await _requestAndroidGalleryPermission();
    } else if (GetPlatform.isIOS) {
      return await _requestIOSGalleryPermission();
    }
    return true; // For other platforms
  }

  // Android-specific gallery permission handling
  Future<bool> _requestAndroidGalleryPermission() async {
    // Try different permission strategies for different Android versions

    // Strategy 1: Try photos permission (Android 13+)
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

    // Strategy 3: Try external storage permission
    var external_storage_status = await Permission.manageExternalStorage.status;
    log('External storage permission status: $external_storage_status');

    if (external_storage_status.isGranted) {
      return true;
    }

    // Check if any permission is permanently denied
    if (photos_status.isPermanentlyDenied ||
        storage_status.isPermanentlyDenied) {
      _showPermissionDeniedDialog('갤러리');
      return false;
    }

    return false;
  }

  // iOS-specific gallery permission handling
  Future<bool> _requestIOSGalleryPermission() async {
    var status = await Permission.photos.status;
    log('iOS Photos permission status: $status');

    if (status.isDenied) {
      status = await Permission.photos.request();
      log('iOS Photos permission after request: $status');
    }

    if (status.isPermanentlyDenied) {
      _showPermissionDeniedDialog('사진');
      return false;
    }

    return status.isGranted;
  }

  // Show permission denied dialog with settings option
  void _showPermissionDeniedDialog(String permissionType) {
    Get.snackbar(
      '권한 필요',
      '설정에서 $permissionType 접근 권한을 허용해주세요.',
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 5),
      mainButton: TextButton(
        onPressed: () => openAppSettings(),
        child: const Text('설정으로 이동', style: TextStyle(color: Colors.white)),
      ),
    );
  }

  // Take picture from camera
  Future<void> takePhotoFromCamera() async {
    try {
      bool hasPermission = await _requestCameraPermission();
      if (!hasPermission) {
        Get.snackbar(
          '권한 필요',
          '카메라 권한이 필요합니다.',
          snackPosition: SnackPosition.BOTTOM,
        );
        return;
      }

      is_loading.value = true;
      final XFile? photo = await _picker.pickImage(
        source: ImageSource.camera,
        maxWidth: 1800,
        maxHeight: 1800,
        imageQuality: 85,
      );

      if (photo != null) {
        profile_image.value = File(photo.path);
        Get.snackbar('성공', '사진이 촬영되었습니다.', snackPosition: SnackPosition.BOTTOM);
      }
    } catch (e) {
      Get.snackbar(
        '오류',
        '사진 촬영 중 오류가 발생했습니다: ${e.toString()}',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      is_loading.value = false;
    }
  }

  // Pick image from gallery
  Future<void> pickImageFromGallery() async {
    try {
      bool hasPermission = await _requestGalleryPermission();
      if (!hasPermission) {
        Get.snackbar(
          '권한 필요',
          '갤러리 접근 권한이 필요합니다.',
          snackPosition: SnackPosition.BOTTOM,
        );
        return;
      }

      is_loading.value = true;

      // Try to pick image with error handling
      XFile? image;
      try {
        image = await _picker.pickImage(
          source: ImageSource.gallery,
          maxWidth: 1800,
          maxHeight: 1800,
          imageQuality: 85,
        );
      } catch (e) {
        log('Error picking image: $e');
        // If direct gallery access fails, try with different options
        if (GetPlatform.isAndroid) {
          try {
            image = await _picker.pickImage(
              source: ImageSource.gallery,
              imageQuality: 85,
            );
          } catch (e2) {
            log('Secondary attempt failed: $e2');
            throw Exception('갤러리 접근에 실패했습니다. 권한을 확인해주세요.');
          }
        } else {
          rethrow;
        }
      }

      if (image != null) {
        profile_image.value = File(image.path);
        Get.snackbar(
          '성공',
          '이미지가 선택되었습니다.',
          snackPosition: SnackPosition.BOTTOM,
        );
      } else {
        log('No image selected');
      }
    } catch (e) {
      log('Gallery picker error: $e');
      Get.snackbar(
        '오류',
        '이미지 선택 중 오류가 발생했습니다: ${e.toString()}',
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 3),
      );
    } finally {
      is_loading.value = false;
    }
  }

  // Show image picker options
  void showImagePickerOptions() {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              '아바타 등록',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildImageOption(
                  icon: Icons.camera_alt,
                  label: '카메라',
                  onTap: () {
                    Get.back();
                    takePhotoFromCamera();
                  },
                ),
                _buildImageOption(
                  icon: Icons.photo_library,
                  label: '갤러리',
                  onTap: () {
                    Get.back();
                    pickImageFromGallery();
                  },
                ),
              ],
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildImageOption({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(30),
            ),
            child: Icon(icon, size: 30, color: Colors.grey[600]),
          ),
          const SizedBox(height: 8),
          Text(label, style: TextStyle(fontSize: 14, color: Colors.grey[600])),
        ],
      ),
    );
  }

  // Navigate to user profile page
  void navigateToUserProfile() {
    Get.toNamed('/user-info');
  }

  // Debug method to check all permissions
  Future<void> checkAllPermissions() async {
    log('=== Permission Status Check ===');
    log(
      'Platform: ${GetPlatform.isAndroid
          ? "Android"
          : GetPlatform.isIOS
          ? "iOS"
          : "Other"}',
    );

    var camera_status = await Permission.camera.status;
    var photos_status = await Permission.photos.status;
    var storage_status = await Permission.storage.status;

    log('Camera: $camera_status');
    log('Photos: $photos_status');
    log('Storage: $storage_status');

    if (GetPlatform.isAndroid) {
      var external_storage_status =
          await Permission.manageExternalStorage.status;
      log('External Storage: $external_storage_status');
    }

    log('=== End Permission Check ===');
  }
}
