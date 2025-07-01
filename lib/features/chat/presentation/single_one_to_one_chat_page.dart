import 'package:flutter/material.dart';
    import 'package:flutter_screenutil/flutter_screenutil.dart';
    import 'package:flutter_svg/flutter_svg.dart';

    import '../../../base/constants/app_colors.dart';
import '../../video call/video_call.dart';

    class SingleOneToOneChatPage extends StatelessWidget {
      const SingleOneToOneChatPage({super.key});

      @override
      Widget build(BuildContext context) {
        return Scaffold(
          backgroundColor: AppColors.bodyColor,
          body: Column(
            children: [
              _topAppBar(context),
              Expanded(child: _chatBodyWidget(context)),
              _buildSendMessageField(),
            ],
          ),
        );
      }

      Widget _topAppBar(BuildContext context) {
        return Container(
          padding: EdgeInsets.only(top: 45.h, left: 15.w, right: 15.w, bottom: 20.h),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(36.r)),
            color: AppColors.whiteColor,
          ),
          child: Row(
            children: [
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: _buildIconContainer(icon: Icons.arrow_back_ios_new_rounded),
              ),
              SizedBox(width: 15.w),
              _buildProfileAvatar(),
              SizedBox(width: 8.w),
              _buildUserStatus(),
              const Spacer(),
            _buildIconContainer(
                iconString: "assets/images/video_call_icon.svg",
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => VideoCallScreen()),
                  );
                },
              ),
              SizedBox(width: 20.w),
              _buildIconContainer(iconString: "assets/images/call_icon.svg"),
            ],
          ),
        );
      }

      Widget _chatBodyWidget(BuildContext context) {
        return ListView(
          padding: EdgeInsets.only(left: 15.w, right: 15.w, top: 30.h),
          children: [
            _buildMessage(message: "Hello there, this is me", isMe: false),
            SizedBox(height: 15.h),
            _buildMessage(message: "Hey! How are you?", isMe: true),
            SizedBox(height: 15.h),
            _buildMessage(message: "I'm good, what about you?", isMe: false),
            SizedBox(height: 15.h),
            _buildMessage(message: "I'm great, just working on a project!", isMe: true),
          ],
        );
      }

      Widget _buildSendMessageField() {
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 25.w, vertical: 10.h),
          child: Container(
            height: 55.h,
            decoration: BoxDecoration(
              color: AppColors.whiteColor,
              borderRadius: BorderRadius.circular(30.r),
            ),
            padding: EdgeInsets.symmetric(horizontal: 10.w),
            child: Row(
              children: [
                PopupMenuButton<String>(
                  offset: Offset(0, -190.h),
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  onSelected: (value) {
                    // Handle menu selection
                  },
                  itemBuilder: (BuildContext context) => [
                    PopupMenuItem<String>(
                      value: 'voice_note',
                      child: Row(
                        children: [
                          SvgPicture.asset(
                            "assets/voice_icon.svg",
                            height: 20.h,
                            width: 20.w,
                          ),
                          SizedBox(width: 10.w),
                          Text("Voice note", style: TextStyle(fontSize: 14.sp)),
                        ],
                      ),
                    ),
                    const PopupMenuDivider(),
                    PopupMenuItem<String>(
                      value: 'gallery',
                      child: Row(
                        children: [
                          SvgPicture.asset(
                            "assets/images/gallary_icon.svg",
                            height: 20.h,
                            width: 20.w,
                          ),
                          SizedBox(width: 10.w),
                          Text("Gallery", style: TextStyle(fontSize: 14.sp)),
                        ],
                      ),
                    ),
                    const PopupMenuDivider(),
                    PopupMenuItem<String>(
                      value: 'camera',
                      child: Row(
                        children: [
                          SvgPicture.asset(
                            "assets/camera_icon.svg",
                            height: 20.h,
                            width: 20.w,
                          ),
                          SizedBox(width: 10.w),
                          Text("Camera", style: TextStyle(fontSize: 14.sp)),
                        ],
                      ),
                    ),
                  ],
                  child: Container(
                    width: 45.w,
                    height: 45.h,
                    decoration: BoxDecoration(
                      color: AppColors.bodyColor,
                      borderRadius: BorderRadius.circular(18.r),
                    ),
                    padding: EdgeInsets.all(12.w),
                    child: SvgPicture.asset("assets/images/document_icon.svg"),
                  ),
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: TextFormField(
                    decoration: InputDecoration(
                      hintText: "Send Message",
                      hintStyle: TextStyle(
                        fontSize: 14.sp,
                        color: Colors.grey.shade500,
                        fontWeight: FontWeight.w400,
                      ),
                      border: InputBorder.none,
                    ),
                  ),
                ),
                SizedBox(width: 10.w),
                Container(
                  width: 50.w,
                  height: 35.h,
                  decoration: BoxDecoration(
                    color: AppColors.primaryColor,
                    borderRadius: BorderRadius.circular(18.r),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primaryColor.withOpacity(0.3),
                        blurRadius: 10,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  padding: EdgeInsets.all(13.w),
                  child: SvgPicture.asset(
                    "assets/images/send_icon.svg",
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        );
      }

      Widget _buildMessage({required String message, required bool isMe}) {
        return Row(
          mainAxisAlignment: isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
          children: [
            if (!isMe) _buildProfileAvatar(),
            SizedBox(width: 10.w),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 25.w, vertical: 15.h),
              decoration: BoxDecoration(
                color: isMe ? AppColors.primaryColor : AppColors.whiteColor,
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(20.r),
                  bottomRight: isMe ? Radius.circular(0.r) : Radius.circular(20.r),
                  bottomLeft: isMe ? Radius.circular(20.r) : Radius.circular(0.r),
                  topLeft: Radius.circular(20.r),
                ),
              ),
              child: Text(
                message,
                style: TextStyle(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w400,
                  color: isMe ? Colors.white : Colors.black,
                ),
              ),
            ),
            if (isMe) SizedBox(width: 10.w),
          ],
        );
      }

      Widget _buildProfileAvatar() {
        return Container(
          height: 35.h,
          width: 35.w,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.primaryColor,
          ),
        );
      }

      Widget _buildUserStatus() {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "User Name",
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14.sp),
            ),
            Text(
              "Online",
              style: TextStyle(fontWeight: FontWeight.w400, color: Colors.green, fontSize: 12.sp),
            ),
          ],
        );
      }

     Widget _buildIconContainer({IconData? icon, String? iconString, VoidCallback? onTap}) {
        return GestureDetector(
          onTap: onTap, // Handle tap events
          child: Container(
            height: 30.h,
            width: 36.w,
            padding: EdgeInsets.all(7.w),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10.r),
              color: AppColors.bodyColor,
            ),
            child: icon != null
                ? Icon(icon, size: 14.r, color: Colors.black)
                : iconString != null
                    ? SvgPicture.asset(iconString, height: 12.h, width: 12.w)
                    : const SizedBox(),
          ),
        );
      }
    }