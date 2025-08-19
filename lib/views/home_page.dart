import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:supercode_demo/controllers/home_controller.dart';
import 'package:supercode_demo/utils/color.dart';
import 'package:supercode_demo/views/campaign_detail_page.dart';
import 'package:supercode_demo/views/user/user_info_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final HomeController controller = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // _buildHeader(),
              greetingSection(),
              campaignSummarySection(),
              menuSection(),
            ],
          ),
        ),
      ),
    );
  }

  Widget greetingSection() {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  '안녕하세요,',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                Obx(
                  () => Text(
                    controller.user_name.value,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Gap(16),
          InkWell(
            onTap: controller.showImagePickerOptions,
            child: Obx(
              () => CircleAvatar(
                radius: 40,
                backgroundColor: Colors.grey[200],
                backgroundImage: controller.profile_image.value != null
                    ? FileImage(controller.profile_image.value!)
                    : null,
                child: controller.profile_image.value == null
                    ? cameraPlaceholder()
                    : null,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget cameraPlaceholder() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.add_a_photo, size: 23, color: Colors.grey),
        Text(
          "이미지 등록",
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget campaignSummarySection() {
    return InkWell(
      onTap: () {
        Get.to(() => CampaignDetailPage());
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: hexToColor("#FCFCFC"),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: const Text(
                    '나의 캠페인',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                Icon(Icons.arrow_forward_ios, size: 14, color: Colors.black),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                campaignStat('신청', controller.total_campaigns),
                Icon(
                  Icons.arrow_forward_ios_outlined,
                  size: 18,
                  color: Colors.grey,
                ),
                campaignStat('진행중', controller.active_campaigns),
                Icon(
                  Icons.arrow_forward_ios_outlined,
                  size: 18,
                  color: Colors.grey,
                ),
                campaignStat('완료', controller.completed_campaigns),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget campaignStat(String label, RxInt value) {
    return Column(
      children: [
        Obx(
          () => Text(
            value.value.toString(),
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            color: Colors.grey,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget menuSection() {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          menuItem(
            Icons.person_outline,
            '내 정보',
            onTap: () {
              Get.to(() => UserInfoPage());
            },
          ),
          menuItem(Icons.notifications_none, '공지사항'),
          menuItem(Icons.help_outline, '1:1문의'),
          menuItem(Icons.quiz_outlined, 'FAQ'),
          menuItem(Icons.policy_outlined, '학번 및 정책'),
          menuItem(Icons.login_outlined, '로그아웃'),
          menuItem(Icons.school_outlined, '학생발탁'),
        ],
      ),
    );
  }

  Widget menuItem(IconData icon, String title, {VoidCallback? onTap}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 4),
          child: Row(
            children: [
              Icon(icon, color: Colors.grey[600], size: 20),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.black87,
                  ),
                ),
              ),
              Icon(Icons.chevron_right, color: Colors.grey[400], size: 20),
            ],
          ),
        ),
      ),
    );
  }
}
