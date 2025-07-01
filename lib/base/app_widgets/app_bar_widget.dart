import 'package:flutter/material.dart';
        import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants/app_colors.dart';


        class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
          final String title;
          final VoidCallback? onBack;
          final Widget? trailing;

          const AppBarWidget({
            Key? key,
            required this.title,
            this.onBack,
            this.trailing,
          }) : super(key: key);

          @override
          Widget build(BuildContext context) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: AppBar(
                backgroundColor: AppColors.bodyColor,
                centerTitle: true,
                scrolledUnderElevation: 0.0,
                title: Text(
                  title,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18.sp),
                ),
                leadingWidth: 75.w,
                leading: GestureDetector(
                  onTap: onBack ?? () => Navigator.of(context).pop(),
                  child: Container(
                    height: 45,
                    width: 45,
                    margin: EdgeInsets.only(top: 8.h, bottom: 8.h, right: 50),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(7),
                      color: AppColors.whiteColor,
                    ),
                    child: Icon(Icons.arrow_back_ios_new_rounded, size: 16.r),
                  ),
                ),
                actions: [
                  if (trailing != null) Padding(
                    padding: EdgeInsets.only(right: 0.w),
                    child: trailing,
                  ),
                ],
              ),
            );
          }

          @override
          Size get preferredSize => const Size.fromHeight(kToolbarHeight);
        }