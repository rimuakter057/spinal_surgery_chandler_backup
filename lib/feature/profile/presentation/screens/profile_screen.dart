import 'package:chandler_app/feature/auth/controller/auth_controller.dart';
import 'package:chandler_app/core/router/route_path.dart';
import 'package:chandler_app/helper/responsive_helper/responsive_helper.dart';
import 'package:chandler_app/helper/shared_prefe/shared_prefe.dart';
import 'package:chandler_app/share/widgets/custom_appbar/custom_appbar.dart';
import 'package:chandler_app/share/widgets/custom_container/custom_container.dart';
import 'package:chandler_app/share/widgets/custom_image/custom_image.dart';
import 'package:chandler_app/share/widgets/custom_profile_image.dart';
import 'package:chandler_app/utils/app_assets/app_assets.dart';
import 'package:chandler_app/utils/app_const/app_const.dart';
import 'package:chandler_app/utils/app_text/app_text.dart';
import 'package:chandler_app/utils/color/app_colors.dart';
import 'package:chandler_app/utils/extension/base_extension.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {

  final AuthController authController = Get.find<AuthController>();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      authController.fetchProfile();
    });
  }

  @override
  Widget build(BuildContext context) {



    return Scaffold(
      appBar: AppBar(
        title: Text("Profile", style: context.titleSmall),
        actions: [

          IconButton(onPressed: ()async{


              await SharePrefsHelper.remove(AppConstant.bearerToken);
              await SharePrefsHelper.remove(AppConstant.userId);

              context.goNamed(RoutesPath.loginScreen);



          }, icon: Icon(Icons.logout_outlined,color: AppColors.black,))
        ],

      ),

      body: Obx(() {
        final bool isLoading = authController.isLoadingProfile.value;
        final profile = authController.profileData.value;

        return SingleChildScrollView(
          child: Padding(
            padding: ResponsiveHelper.all(16),
            child: Column(
              children: [
                _buildEditProfile(context:context,image:profile?["avatar"] ??AppConstant.unknown),

                SizedBox(height: ResponsiveHelper.spacing(12)),
                /// Name
                Text(
                  isLoading ? "" : profile?['full_name'] ?? '',
                  style: context.bodyLarge,
                ),

                SizedBox(height: ResponsiveHelper.spacing(4)),

                /// Address
                Text(
                  isLoading ? "" : profile?['address'] ?? '',
                  style: context.bodyMedium.copyWith(color: AppColors.greyTextColor),
                ),

                SizedBox(height: ResponsiveHelper.spacing(16)),

                _buildDeliveryDetails(context, profile, isLoading),
              ],
            ),
          ),
        );
      }),
    );
  }

  Stack _buildEditProfile({required BuildContext context,required String image}) {
    return Stack(
      alignment: Alignment.bottomRight,
      children: [
        CustomProfileAvatar(
          width: ResponsiveHelper.iconSize(78),
          height: ResponsiveHelper.iconSize(78),
          image:image,
        ),
        GestureDetector(
          onTap: () {
            context.pushNamed(RoutesPath.editProfileScreen);
          },
          child: Container(
            padding: ResponsiveHelper.all(4),
            decoration: BoxDecoration(
              color: AppColors.blueColor,
              shape: BoxShape.circle,
            ),
            child: CustomImage(imageSrc: AppAssets.edit),
          ),
        ),
      ],
    );
  }

  CustomContainer _buildDeliveryDetails(
      BuildContext context,
      Map<String, dynamic>? profile,
      bool isLoading,
      ) {
    return CustomContainer(
      backgroundColor: AppColors.navUnselectedColor,
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Name
          Text(
            AppText.nameLabel,
            style: context.bodyMedium.copyWith(color: AppColors.white),
          ),
          SizedBox(height: ResponsiveHelper.spacing(4)),
          Text(
            isLoading ? "" : profile?['full_name'] ?? '',
            style: context.bodyMedium.copyWith(color: AppColors.white),
          ),

          SizedBox(height: ResponsiveHelper.spacing(16)),




          /// Email
          Text(
            AppText.emailLabel,
            style: context.bodyMedium.copyWith(color: AppColors.white),
          ),
          SizedBox(height: ResponsiveHelper.spacing(4)),
          Text(
            isLoading ? "" : profile?['email'] ?? '',
            style: context.bodyMedium.copyWith(color: AppColors.white),
          ),
        ],
      ),
    );
  }
}