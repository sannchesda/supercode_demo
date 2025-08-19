import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supercode_demo/components/customer_app_bar.dart';
import '../controllers/password_change_controller.dart';
import '../utils/color.dart';

class EditPasswordPage extends StatelessWidget {
  const EditPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PasswordChangeController());

    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Column(
          children: [
            CustomerAppBar(title: "비밀번호 설정"),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Form(
                    key: controller.form_key,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 40),

                        // Current Password Field
                        _buildPasswordField(
                          label: '기존 비밀번호 *',
                          controller: controller.current_password_controller,
                          validator: controller.validateCurrentPassword,
                          isVisible: controller.is_current_password_visible,
                          onToggleVisibility:
                              controller.toggleCurrentPasswordVisibility,
                          placeholder: '8-16자, 영문, 숫자 사용',
                        ),

                        // New Password Field
                        _buildPasswordField(
                          label: '새 비밀번호 *',
                          controller: controller.new_password_controller,
                          validator: controller.validateNewPassword,
                          isVisible: controller.is_new_password_visible,
                          onToggleVisibility:
                              controller.toggleNewPasswordVisibility,
                          placeholder: '8-16자, 영문, 숫자, 특수문자 사용',
                        ),

                        // Confirm Password Field
                        _buildPasswordField(
                          label: '비밀번호 확인 *',
                          controller: controller.confirm_password_controller,
                          validator: controller.validateConfirmPassword,
                          isVisible: controller.is_confirm_password_visible,
                          onToggleVisibility:
                              controller.toggleConfirmPasswordVisibility,
                          placeholder: '비밀번호를 재입력해 주세요',
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Obx(
              () => Container(
                width: double.infinity,
                height: 56,
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: ElevatedButton(
                  onPressed: controller.is_loading.value
                      ? null
                      : controller.changePassword,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: controller.is_loading.value
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              Colors.white,
                            ),
                          ),
                        )
                      : const Text(
                          '변경하기',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }

  Widget _buildPasswordField({
    required String label,
    required TextEditingController controller,
    required String? Function(String?) validator,
    required RxBool isVisible,
    required VoidCallback onToggleVisibility,
    required String placeholder,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 8),
          Obx(
            () => TextFormField(
              controller: controller,
              validator: validator,
              obscureText: !isVisible.value,
              decoration: InputDecoration(
                hintText: placeholder,
                hintStyle: TextStyle(color: Colors.grey[400]),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: Colors.grey[300]!),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: Colors.grey[300]!),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: AppColors.primary),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: Colors.red),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 16,
                ),
                suffixIcon: IconButton(
                  onPressed: onToggleVisibility,
                  icon: Icon(
                    isVisible.value ? Icons.visibility_off : Icons.visibility,
                    color: Colors.grey[400],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
