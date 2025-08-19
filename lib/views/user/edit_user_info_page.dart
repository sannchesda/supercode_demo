import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supercode_demo/components/customer_app_bar.dart';
import 'package:supercode_demo/components/customer_text_formfield.dart';
import 'package:supercode_demo/controllers/edit_user_info_controller.dart';
import 'package:supercode_demo/utils/color.dart';

class EditUserInfoPage extends StatelessWidget {
  const EditUserInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    final EditUserInfoController controller = Get.put(EditUserInfoController());

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          CustomerAppBar(title: "기본정보"),
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Form(
                  key: controller.form_key,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 20),

                      // Name Field
                      CustomTextFormField(
                        label: '아이디',
                        controller: controller.name_controller,
                      ),

                      // Email Field
                      CustomTextFormField(
                        label: '이름',
                        controller: controller.name_controller,
                      ),
                      const SizedBox(height: 16),
                      CustomTextFormField(
                        label: '이메일',
                        controller: controller.email_controller,
                        keyboardType: TextInputType.emailAddress,
                      ),

                      // Phone Field with Change Button
                      _buildPhoneField(controller),

                      // Gender Field
                      CustomTextFormField(
                        label: '내역',
                        controller: controller.gender_controller,
                      ),

                      // Instagram ID Field
                      CustomTextFormField(
                        label: '인스타그램 아이디',
                        controller: controller.instagram_controller,
                      ),

                      // Blog URL Field
                      CustomTextFormField(
                        label: '내 자주 가는 웹사이트',
                        controller: controller.blog_controller,
                        keyboardType: TextInputType.url,
                      ),

                      // Portfolio Upload Section
                      portfolioSection(controller),

                      const SizedBox(height: 40),

                      // Save Button
                      Obx(
                        () => SizedBox(
                          width: double.infinity,
                          height: 56,
                          child: ElevatedButton(
                            onPressed: controller.is_loading.value
                                ? null
                                : controller.saveUserInfo,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              elevation: 0,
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
                                    '저장하기',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPhoneField(EditUserInfoController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '휴대폰 번호',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: controller.phone_controller,
                  keyboardType: TextInputType.phone,
                  decoration: InputDecoration(
                    hintText: '휴대폰 번호를 입력해주세요',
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
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 16,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              SizedBox(
                height: 56,
                child: ElevatedButton(
                  onPressed: controller.changePhoneNumber,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                  ),
                  child: const Text(
                    '변경하기',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget portfolioSection(EditUserInfoController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '포트폴리오',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey[300]!),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Obx(
                    () => Text(
                      controller.portfolio_file_name.value.isEmpty
                          ? '파일을 선택해주세요'
                          : controller.portfolio_file_name.value,
                      style: TextStyle(
                        color: controller.portfolio_file_name.value.isEmpty
                            ? Colors.grey[400]
                            : Colors.black87,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                IconButton(
                  onPressed: controller.uploadPortfolio,
                  icon: Icon(Icons.attach_file, color: AppColors.primary),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
