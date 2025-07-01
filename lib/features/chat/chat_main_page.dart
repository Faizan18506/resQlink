import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:resqlink/features/chat/presentation/one_to_one_chat_tab.dart';

import '../../base/app_widgets/app_bar_widget.dart';
import '../../base/app_widgets/form_field_widget.dart';
import '../../base/constants/app_colors.dart';

class ChatMainPage extends StatefulWidget {
  const ChatMainPage({super.key});

  @override
  State<ChatMainPage> createState() => _ChatMainPageState();
}

class _ChatMainPageState extends State<ChatMainPage> with SingleTickerProviderStateMixin {
  TextEditingController _searchController = TextEditingController();
  bool _isWindowVisible = false;
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _searchController.dispose();
    _tabController.dispose();
    super.dispose();
  }

  Widget _buildBroadcastIcon() {
    return Container(
      width: 30.w, // Same width as other icons' space
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: EdgeInsets.only(left: 2.w), // Fine-tune icon position
        child: SvgPicture.asset("assets/images/broadcost.svg"),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBarWidget(
          title: "Chats",
          onBack: () {
            // Debug: Check if we can pop
            if (Navigator.canPop(context)) {
              Navigator.pop(context);
            } else {
              // If can't pop, navigate to a specific route (like home)
              Navigator.pushReplacementNamed(context, '/'); // Replace with your home route
            }
          },
        ),
        // floatingActionButton: _tabController.index == 1 // Show FAB only on "Chats" tab
        //     ? FloatingActionButton(
        //         backgroundColor: AppColors.primaryColor,
        //         child: Icon(
        //           _isWindowVisible ? Icons.close : Icons.add,
        //           color: AppColors.whiteColor,
        //         ),
        //         onPressed: () {
        //           setState(() {
        //             _isWindowVisible = !_isWindowVisible;
        //           });
        //         },
        //       )
        //     : null,
        floatingActionButton: _tabController.index == 1 // Show FAB only on "Chats" tab
            ? FloatingActionButton(
          backgroundColor: AppColors.primaryColor,
          child: Icon(
            Icons.add,
            color: AppColors.whiteColor,
          ),
          onPressed: () {
            // Navigator.pushNamed(
            //   // context,
            //   // PageConst.contactsPage,
            //   // arguments: {'isGroupChat': false}, // Pass arguments if needed
            // );
          },
        )
            : null,
        backgroundColor: AppColors.bodyColor,
        body: Stack(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 25.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(vertical: 10.h),
                    margin: EdgeInsets.symmetric(vertical: 10.h),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20.r),
                      color: AppColors.whiteColor,
                    ),
                    child: TabBar(
                      controller: _tabController,
                      onTap: (index) {
                        setState(() {}); // Update FAB visibility when tab changes
                      },
                      dividerColor: Colors.transparent,
                      indicatorSize: TabBarIndicatorSize.tab,
                      indicator: BoxDecoration(
                        color: AppColors.primaryColor,
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      labelStyle: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500),
                      unselectedLabelStyle: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500),
                      labelColor: Colors.white,
                      unselectedLabelColor: AppColors.blackColor,
                      tabs: const [
                        Tab(text: "Broadcast"),
                        Tab(text: "Chats"),
                        Tab(text: "Groups"),
                      ],
                    ),
                  ),
                  SizedBox(height: 15.h),
                  FormFieldWidget(
                    hint: "Search",
                    controller: _searchController, // Use the actual controller
                    hasBorder: false,
                  ),
                  SizedBox(height: 15.h),
                  Expanded(
                    child: TabBarView(
                      controller: _tabController,
                      children: const [
                        // BroadcastChatTab(),
                        OneToOneChatTab(),
                        // GroupChatTab(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            if (_isWindowVisible)
              Positioned(
                bottom: 40.h,
                left: 80.w,
                child: Material(
                  elevation: 8,
                  borderRadius: BorderRadius.circular(20.r),
                  child: Container(
                    width: 200.w,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ListTile(
                          leading: SvgPicture.asset("assets/images/new_chat_icon.svg"),
                          title: const Text("New chat"),
                          onTap: () {
                            setState(() {
                              _isWindowVisible = false;
                            });
                            // Navigator.pushNamed(
                            //   context,
                            //   PageConst.contactsPage,
                            //   arguments: {'isGroupChat': false},
                            // );
                          },
                        ),
                        ListTile(
                          leading: _buildBroadcastIcon(),
                          title: const Text("New Broadcast"),
                          onTap: () {
                            setState(() {
                              _isWindowVisible = false;
                            });
                          },
                        ),
                        ListTile(
                          leading: SvgPicture.asset("assets/images/group_icon.svg"),
                          title: const Text("New Group"),
                          onTap: () {
                            setState(() {
                              _isWindowVisible = false;
                            });
                            // Navigator.pushNamed(
                            //   context,
                            //   PageConst.contactsPage,
                            //   arguments: {'isGroupChat': true},
                            // );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}