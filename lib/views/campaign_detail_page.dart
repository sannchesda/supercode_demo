import 'package:extended_image/extended_image.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:supercode_demo/components/customer_app_bar.dart';
import 'package:supercode_demo/utils/color.dart';
import 'package:supercode_demo/utils/constant.dart';

class CampaignDetailPage extends StatefulWidget {
  const CampaignDetailPage({super.key});

  @override
  State<CampaignDetailPage> createState() => _CampaignDetailPageState();
}

class _CampaignDetailPageState extends State<CampaignDetailPage>
    with AutomaticKeepAliveClientMixin {
  // this should be list of object
  List imageList = [
    "image-1.jpg",
    "image-2.jpg",
    "image-3.jpg",
    "image-4.jpg",
    "image-5.jpg",
  ];

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(
            children: [
              CustomerAppBar(title: "캠페인 매칭"),
              TabBar(
                tabs: [
                  Tab(text: "신청"),
                  Tab(text: "진행중"),
                  Tab(text: "완료"),
                ],
              ),
              Expanded(
                child: TabBarView(
                  children: [
                    Center(
                      child: ListView(
                        children: List.generate(imageList.length, (index) {
                          return campaignItem(imageList[index]);
                        }),
                      ),
                    ),
                    Center(child: Text("Favorites Content")),
                    Center(child: Text("Settings Content")),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<String> badgeItems = ["F&B", "패션", "육아/키즈", "리빙/인테리어"];

  Widget campaignItem(String imageName) {
    return Container(
      margin: const EdgeInsets.all(10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: ExtendedImage.asset(
              "${AssetDir.image}/$imageName",
              width: 100,
              height: 100,
              fit: BoxFit.cover,
            ),
          ),
          Gap(12),
          Expanded(
            child: SizedBox(
              height: 100,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Gap(8),
                      Text(
                        "회사명 나오는 자리",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "소개말 나오는 자리입니다 한줄만 나옵니다. 소개말 나",
                        style: TextStyle(fontSize: 12),
                      ),
                    ],
                  ),

                  Row(
                    children: [
                      ...List.generate(badgeItems.length, (index) {
                        return Padding(
                          padding: const EdgeInsets.only(right: 4.0),
                          child: BadgeItem(text: badgeItems[index]),
                        );
                      }),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;
}

class BadgeItem extends StatelessWidget {
  const BadgeItem({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: hexToColor("#F8F3FE"),
        borderRadius: BorderRadius.circular(4),
        // border: Border.all(color: hexToColor("#D9C6FF")),
      ),
      child: Text(
        text,
        style: TextStyle(fontWeight: FontWeight.w600, color: AppColors.primary),
      ),
    );
  }
}
