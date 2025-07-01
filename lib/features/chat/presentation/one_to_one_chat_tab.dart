import 'package:flutter/material.dart';
                import 'package:flutter_screenutil/flutter_screenutil.dart';
                import 'package:flutter_svg/flutter_svg.dart';
                import 'package:resqlink/features/chat/presentation/single_one_to_one_chat_page.dart';

                import '../../../base/constants/app_colors.dart';

                class OneToOneChatTab extends StatelessWidget {
                  const OneToOneChatTab({super.key});

                  @override
                  Widget build(BuildContext context) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Chat",
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 15.h),
                        _broadcastChatCardWidget(
                          onTap: () {},
                          context: context, // Pass context here
                        ),
                      ],
                    );
                  }

                  Widget _broadcastChatCardWidget({required VoidCallback onTap, required BuildContext context}) {
                    return GestureDetector(

                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => SingleOneToOneChatPage()),
                        );
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20.r),
                          color: AppColors.whiteColor,
                        ),
                        child: Row(
                          children: [
                            InkWell(

                              child: Container(
                                height: 40.h,
                                width: 40.w,
                                decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.red),
                              ),
                            ),
                            SizedBox(width: 15.w),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Fahad",
                                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16.sp),
                                ),
                                Text(
                                  "Hi, Sir How are you ?",
                                  style: TextStyle(
                                      fontWeight: FontWeight.w400, fontSize: 13.sp, color: AppColors.greyTextColor),
                                ),
                              ],
                            ),
                            const Spacer(),
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8.r),
                                color: AppColors.bodyColor,
                              ),
                              child: SvgPicture.asset(
                                "assets/images/delete_icon.svg",
                                height: 18.h,
                                width: 18.w,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }
                }