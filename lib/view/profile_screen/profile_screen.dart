import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:app_works/res/image/image.dart';
import 'package:app_works/utils/utils.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shimmer/shimmer.dart';
import '../../data/response/status.dart';
import '../../res/color/color.dart';
import '../../utils/routes/route_name.dart';
import '../../view_model/controllers/fetch_service_controller/fetch_service_controller.dart';
import '../../view_model/controllers/profile_controller/profile_controller.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  FetchServicesController fetchServicesController = Get.put(FetchServicesController());
  ProfileController profileController = Get.put(ProfileController());

  @override
  void initState() {
    super.initState();
    fetchServicesController.fetchUserService();
    profileController.fetchUserProfile();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height * 1;
    final width = MediaQuery.of(context).size.width * 1;
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text(
          "Profile",
          style: GoogleFonts.inter(
            fontSize: 20,
            fontWeight: FontWeight.w500,
            color: AppColors.primaryTextTextColor,
          ),
        ),
        elevation: 0,
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 15),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Obx(() {
              switch (profileController.rxUserProfileRequestStatus.value) {
                case Status.LOADING:
                  return Shimmer.fromColors(
                    baseColor: Colors.blueGrey.withOpacity(0.4),
                    highlightColor: Colors.blueGrey.withOpacity(0.06),
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                            height: height * 0.14,
                            child: Container(
                              width: double.infinity,
                              decoration: const BoxDecoration(
                                  color: Colors.white, shape: BoxShape.circle),
                            ),
                          ),
                          SizedBox(height: height * 0.01),
                          Container(
                            width: width * 0.6,
                            height: height * 0.01,
                            color: Colors.grey[300],
                          ),
                          SizedBox(height: height * 0.008),
                          Container(
                            width: width * 0.5,
                            height: height * 0.01,
                            color: Colors.grey[300],
                          ),
                        ],
                      ),
                    ),
                  );
                case Status.ERROR:
                  return Text(profileController.errorUserProfile.value.toString());
                case Status.COMPLETE:
                  final profileData = profileController.userProfile;
                  return Column(
                    children: [
                      CachedNetworkImage(
                        imageUrl: "https://ui-avatars.com/api/?name=${Uri.encodeComponent(profileData.value!.name)}&size=200&background=random",
                        imageBuilder: (context, imageProvider) => CircleAvatar(
                          radius: 45,
                          backgroundImage: imageProvider,
                          backgroundColor: Colors.transparent,
                        ),
                        placeholder: (context, url) => Shimmer.fromColors(
                          baseColor: Colors.blueGrey.withOpacity(0.4),
                          highlightColor: Colors.blueGrey.withOpacity(0.06),
                          child: CircleAvatar(
                            backgroundColor: Colors.grey[300],
                            radius: 45,
                          ),
                        ),
                        errorWidget: (context, url, error) => CircleAvatar(
                          radius: 45,
                          backgroundColor: AppColors.primaryColor.withOpacity(0.2),
                          child: Text(
                            profileData.value!.name.isNotEmpty
                                ? profileData.value!.name[0].toUpperCase()
                                : "U",
                            style: GoogleFonts.inter(
                              fontSize: 32,
                              fontWeight: FontWeight.w600,
                              color: AppColors.primaryColor,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: height * 0.002),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            profileData.value!.name,
                            style: GoogleFonts.inter(
                              fontSize: 16,
                              color: AppColors.primaryTextTextColor,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(width: 8),
                          GestureDetector(
                            onTap: () {
                              _showEditNameDialog(context);
                            },
                            child: Icon(
                              Icons.edit,
                              size: 18,
                              color: AppColors.primaryColor,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: height * 0.004),
                      Text(
                        "Member Since ${profileData.value!.registrationDate}",
                        style: GoogleFonts.inter(
                          fontSize: 13,
                          color: AppColors.secondaryTextColor,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  );
              }
            }),
            SizedBox(height: height * 0.05),
            // Service Mode Button
            GestureDetector(
              onTap: () {
                if (fetchServicesController.isUserService.value) {
                  Navigator.pushNamed(context, RouteName.servicesScreen);
                } else {
                  Navigator.pushNamed(context, RouteName.startServicesScreen);
                }
              },
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                decoration: BoxDecoration(
                  gradient: AppColors.textGradient,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Image.asset(AppImages.serviceBellIcon, height: 22),
                        SizedBox(width: 10),
                        Text(
                          "Service Mode",
                          style: GoogleFonts.ubuntu(
                            fontSize: 19,
                            fontWeight: FontWeight.w400,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                    CircleAvatar(
                      radius: 13,
                      backgroundColor: AppColors.whiteColor,
                      child: Icon(Icons.arrow_forward, color: AppColors.primaryColor),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: height * 0.03),
            // Menu List
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  menuItem(
                    AppImages.privacyPolicyIcon,
                    "Privacy Policy",
                    AppColors.primaryTextTextColor,
                    onPress: () {
                      Navigator.pushNamed(context, RouteName.privacyPolicyScreen);
                    },
                  ),
                  menuItem(
                    AppImages.termIcon,
                    "Term of Use",
                    AppColors.primaryTextTextColor,
                    onPress: () {
                      Navigator.pushNamed(context, RouteName.termsOfUseScreen);
                    },
                  ),
                  menuItem(
                    AppImages.logoutIcon,
                    "Logout",
                    AppColors.redColor,
                    onPress: () {
                      _showLogOutDialog(context);
                    },
                  ),
                  menuItem(
                    AppImages.deleteAccountIcon,
                    "Delete Account",
                    AppColors.redColor,
                    onPress: () {
                      _showDeleteAccountDialog(context);
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  //Custom Menu Item Widget
  Widget menuItem(String image, String title, Color color, {required VoidCallback onPress}) {
    return GestureDetector(
      onTap: onPress,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12.0),
        child: Row(
          children: [
            Image.asset(image, height: 22),
            SizedBox(width: 45),
            Text(
              title,
              style: GoogleFonts.ubuntu(
                fontSize: 17,
                fontWeight: FontWeight.w400,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Edit Name Dialog
  void _showEditNameDialog(BuildContext context) {
    final height = MediaQuery.of(context).size.height * 1;
    final width = MediaQuery.of(context).size.width * 1;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15.0),
          ),
          child: Container(
            padding: const EdgeInsets.all(20.0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: Colors.white,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Edit Name",
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    color: AppColors.primaryTextTextColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: height * 0.02),
                TextField(
                  controller: profileController.nameController,
                  focusNode: profileController.nameFocusNode,
                  decoration: InputDecoration(
                    hintText: "Enter your name",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: AppColors.primaryColor),
                    ),
                  ),
                ),
                SizedBox(height: height * 0.025),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      child: Text(
                        "Cancel",
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          color: AppColors.secondaryTextColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    ElevatedButton(
                      onPressed: () {
                        profileController.updateProfileName();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Text(
                        "Save",
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          color: AppColors.whiteColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showLogOutDialog(BuildContext context) {
    final height = MediaQuery.of(context).size.height * 1;
    final width = MediaQuery.of(context).size.width * 1;
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.0),
          ),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 21),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Colors.white,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "Are you sure you want to log out of App?",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: AppColors.primaryTextTextColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: height * 0.01),
                const Divider(thickness: 1, color: AppColors.grayColor),
                SizedBox(height: height * 0.023),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.of(context).pop();
                      },
                      child: Container(
                        height: height * 0.045,
                        width: width * 0.35,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: const Color(0xff3C3C43),
                        ),
                        child: Center(
                          child: Text(
                            "Cancel",
                            style: GoogleFonts.poppins(
                              fontSize: 13,
                              color: AppColors.whiteColor,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: width * 0.015),
                    GestureDetector(
                      onTap: () {
                        Navigator.of(context).pop();
                        Utils().logout(context);
                      },
                      child: Container(
                        height: height * 0.045,
                        width: width * 0.35,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: AppColors.primaryColor,
                        ),
                        child: Center(
                          child: Text(
                            "Log out",
                            style: GoogleFonts.poppins(
                              fontSize: 13,
                              color: AppColors.whiteColor,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showDeleteAccountDialog(BuildContext context) {
    final height = MediaQuery.of(context).size.height * 1;
    final width = MediaQuery.of(context).size.width * 1;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.0),
          ),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 21),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Colors.white,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.warning_amber_rounded,
                  color: AppColors.redColor,
                  size: 50,
                ),
                SizedBox(height: height * 0.015),
                Text(
                  "Delete Account?",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    color: AppColors.primaryTextTextColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: height * 0.01),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15.0),
                  child: Text(
                    "This action cannot be undone. All your data will be permanently deleted.",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      color: AppColors.secondaryTextColor,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
                SizedBox(height: height * 0.01),
                const Divider(thickness: 1, color: AppColors.grayColor),
                SizedBox(height: height * 0.023),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.of(context).pop();
                      },
                      child: Container(
                        height: height * 0.045,
                        width: width * 0.35,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: const Color(0xff3C3C43),
                        ),
                        child: Center(
                          child: Text(
                            "Cancel",
                            style: GoogleFonts.poppins(
                              fontSize: 13,
                              color: AppColors.whiteColor,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: width * 0.015),
                    GestureDetector(
                      onTap: () {
                        Navigator.of(context).pop();
                        profileController.deleteUserAccount(context);
                      },
                      child: Container(
                        height: height * 0.045,
                        width: width * 0.35,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: AppColors.redColor,
                        ),
                        child: Center(
                          child: Text(
                            "Delete",
                            style: GoogleFonts.poppins(
                              fontSize: 13,
                              color: AppColors.whiteColor,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

}
