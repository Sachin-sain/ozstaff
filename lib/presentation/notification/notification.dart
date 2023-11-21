import 'package:easy_image_viewer/easy_image_viewer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozstaff/constants/appcolors.dart';
import 'package:ozstaff/constants/apptextstyle.dart';
import 'package:ozstaff/constants/constants.dart';
import 'package:ozstaff/constants/dimensions.dart';
import 'package:ozstaff/constants/fontsize.dart';
import 'package:ozstaff/constants/images.dart';
import 'package:ozstaff/presentation/notification/notification_controller.dart';
import 'package:ozstaff/utils/extensions.dart';
import 'package:ozstaff/widgets/no_record_container.dart';
import 'package:ozstaff/widgets/oz_activity_indicator.dart';
import 'package:ozstaff/widgets/oz_appbar.dart';
import 'package:ozstaff/widgets/oz_container.dart';
import 'package:ozstaff/widgets/oz_scaffold.dart';
import 'package:ozstaff/widgets/oz_text_widget.dart';
import 'package:ozstaff/widgets/spacing.dart';
import 'package:pod_player/pod_player.dart';

class Notification extends StatefulWidget {
  const Notification({super.key});

  @override
  State<Notification> createState() => _NotificationState();
}

class _NotificationState extends State<Notification> {
  final NotificationController notificationController =
      Get.find<NotificationController>();
  @override
  void initState() {
    get();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      id: ControllerBuilders.notificationController,
      init: notificationController,
      builder: (controller) {
        return OZScaffold(
          safeArea: AppColors.white,
          appBar: PreferredSize(
              preferredSize: Size.fromHeight(HeightDimensions.h_60),
              child: Stack(
                children: [
                  const OzAppBar(title: 'Notification', backButton: true),
                  Positioned(
                      top: HeightDimensions.h_13,
                      left: WidthDimensions.w_10,
                      child: GestureDetector(
                        onTap: () => Get.back(),
                        child: SizedBox(
                            height: HeightDimensions.h_28,
                            width: HeightDimensions.h_28,
                            child: Image.asset(Images.backIcon)),
                      ))
                ],
              )),
          body: Stack(
            children: [
              (controller.notificationList.isEmpty && !controller.loading)
                  ? Padding(
                      padding: EdgeInsets.only(bottom: HeightDimensions.h_100),
                      child: const Center(
                        child: SizedBox(
                          height: HeightDimensions.halfDeviceHeight,
                          child: NoRecordContainer(
                              message: Constants.noNotificationMessage,
                              iconName: Images.noNotification),
                        ),
                      ),
                    )
                  : SingleChildScrollView(
                      child: Padding(
                        padding: EdgeInsets.only(
                            left: WidthDimensions.w_20,
                            right: WidthDimensions.w_20,
                            top: HeightDimensions.h_25),
                        child: ListView.builder(
                          shrinkWrap: true,
                          reverse: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: controller.notificationList.length,
                          itemBuilder: (BuildContext context, int index) {
                            final notification =
                                controller.notificationList[index];
                            // VideoPlayerController videoPlayerController =  VideoPlayerController.network(controller.notificationList[index].video ?? '')
                            //   ..initialize().then((_) {});
                            // videoPlayerController.play();
                            return OzContainer(
                              margin: EdgeInsets.only(
                                  bottom: HeightDimensions.h_10),
                              padding: EdgeInsets.only(
                                  top: HeightDimensions.h_12,
                                  bottom: HeightDimensions.h_12,
                                  left: WidthDimensions.w_10,
                                  right: WidthDimensions.w_10),
                              decoration: BoxDecoration(
                                  color: AppColors.borderColorLight
                                      .withOpacity(0.8),
                                  borderRadius: BorderRadius.circular(15)),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  OzContainer(
                                    child: Row(
                                      children: [
                                        OzContainer(
                                            decoration: const BoxDecoration(
                                                color: AppColors.white,
                                                borderRadius: BorderRadius.all(
                                                    Radius.circular(6))),
                                            height: HeightDimensions.h_35,
                                            width: HeightDimensions.h_35,
                                            child: ClipRRect(
                                              borderRadius:
                                                  const BorderRadius.all(
                                                      Radius.circular(6)),
                                              child: Image.network(
                                                  notification.photoUrl ?? ''),
                                            )),
                                        HorizontalSpacing(
                                            width: WidthDimensions.w_15),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            OZTextWidget(
                                                title: notification.title ?? '',
                                                style: AppTextStyle
                                                    .themeBoldNormalTextStyle(
                                                        fontSize:
                                                            FontSize.sp_12)),
                                            OZTextWidget(
                                                title: notification.title !=
                                                        null
                                                    ? notification.createdAt!
                                                        .timeAgo()
                                                    : '',
                                                style: AppTextStyle
                                                    .normalTextStyle(
                                                        FontSize.sp_10,
                                                        AppColors.blackLight))
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                  VerticalSpacing(
                                      height: HeightDimensions.h_10),
                                  if (notification.photoUrl?.isNotEmpty ??
                                      false)
                                    OzContainer(
                                        width: double.infinity,
                                        decoration: const BoxDecoration(
                                            color: AppColors.white,
                                            borderRadius: BorderRadius.all(
                                                Radius.circular(6))),
                                        height: HeightDimensions.h_155,
                                        child: GestureDetector(
                                          onTap: () {
                                            Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                    builder: (context) =>
                                                        VideoPlayer(
                                                          url: notification
                                                                  .video ??
                                                              '',
                                                        )));
                                            // showImageViewer(
                                            //     context,
                                            //     Image.network(notification.photoUrl ?? '',fit: BoxFit.cover).image,
                                            //     swipeDismissible: true,
                                            //     doubleTapZoomable: true);
                                          },
                                          child: ClipRRect(
                                            borderRadius:
                                                const BorderRadius.all(
                                                    Radius.circular(6)),
                                            child: Image.network(
                                              notification.photoUrl ?? '',
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                        )),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ),
              if (controller.loading)
                const Center(
                  child: OZActivityIndicator(),
                )
            ],
          ),
        );
      },
    );
  }

  get() async {
    await notificationController.getNotifications(context);
  }
}

class VideoPlayer extends StatefulWidget {
  final String url;
  const VideoPlayer({super.key, required this.url});

  @override
  State<VideoPlayer> createState() => _VideoPlayerState();
}

class _VideoPlayerState extends State<VideoPlayer> {
  late PodPlayerController videoController;

  @override
  void initState() {
    videoController = PodPlayerController(
        playVideoFrom: PlayVideoFrom.youtube(widget.url),
        podPlayerConfig: const PodPlayerConfig(
          autoPlay: true,
          isLooping: false,
          videoQualityPriority: [1080, 720, 360],
        ))
      ..initialise();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return OZScaffold(
      backgroundColor: Colors.black,
      body: PodVideoPlayer(
        controller: videoController,
        videoAspectRatio: 16 / 9,
      ),
    );
  }

  @override
  void dispose() {
    videoController.dispose();
    super.dispose();
  }
}
