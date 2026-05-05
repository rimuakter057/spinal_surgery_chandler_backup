import 'package:chandler_app/helper/responsive_helper/responsive_helper.dart';
import 'package:chandler_app/share/widgets/custom_image/custom_image.dart';
import 'package:chandler_app/utils/app_assets/app_assets.dart';
import 'package:chandler_app/utils/app_text/app_text.dart';
import 'package:chandler_app/utils/color/app_colors.dart';
import 'package:chandler_app/utils/extension/base_extension.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductCard extends StatelessWidget {
  final String imageUrl;
  final String title;
  final VoidCallback onAddToCart;

  final RxBool isBookmarked; // 🔥 bool → RxBool
  final VoidCallback onInfo;
  final VoidCallback tapDetails;
  // final bool isBookmarked;
  final VoidCallback onBookmark;

  const ProductCard({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.onAddToCart,
    required this.onBookmark,
    required this.onInfo,
    required this.isBookmarked,
    required this.tapDetails,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: ResponsiveHelper.width(164),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(ResponsiveHelper.borderRadius(12)),
      ),
      padding: ResponsiveHelper.all(15),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image Section with Info Icon
          GestureDetector(
            onTap: tapDetails,
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  // 🔥 null / empty image → placeholder
                  child: imageUrl.isEmpty || imageUrl.contains('/null')
                      ? Container(
                          height: ResponsiveHelper.height(90),
                          width: double.infinity,
                          color: Colors.grey.shade200,
                          child: const Icon(
                            Icons.image_not_supported,
                            color: Colors.grey,
                          ),
                        )
                      : Image.network(
                          imageUrl,
                          height: ResponsiveHelper.height(100),
                          width: double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              Container(
                                height: ResponsiveHelper.height(100),
                                width: double.infinity,
                                color: Colors.grey.shade200,
                                child: const Icon(
                                  Icons.image_not_supported,
                                  color: Colors.grey,
                                ),
                              ),
                        ),
                ),
                Positioned(
                  top: 10,
                  right: 10,
                  child: GestureDetector(
                    onTap: onInfo,
                    child: Container(
                      padding: ResponsiveHelper.all(6),
                      decoration: BoxDecoration(
                        // color: Colors.black.withOpacity(0.3),
                        color: AppColors.blackShade,
                        shape: BoxShape.circle,
                      ),
                      child: CustomImage(imageSrc: AppAssets.info),
                    ),
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: ResponsiveHelper.spacing(8)),

          // Title and Bookmark Section
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: context.bodySmall,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),

              // bookmark icon টা Obx দিয়ে wrap করো
              GestureDetector(
                onTap: onBookmark,
                child: Obx(
                  () => CustomImage(
                    imageSrc:
                        isBookmarked
                            .value // 🔥 .value
                        ? AppAssets.saveNav
                        : AppAssets.saveCard,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: ResponsiveHelper.spacing(8)),

          // Add to Cart Button
          InkWell(
            onTap: onAddToCart,
            borderRadius: BorderRadius.circular(
              ResponsiveHelper.borderRadius(12),
            ),
            child: Container(
              width: double.infinity,
              padding: ResponsiveHelper.symmetric(vertical: 6),
              decoration: BoxDecoration(
                color: AppColors
                    .primaryShadeColor, // Light orange/peach background
                borderRadius: BorderRadius.circular(
                  ResponsiveHelper.borderRadius(12),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomImage(imageSrc: AppAssets.cart),
                  SizedBox(width: ResponsiveHelper.spacing(10)),
                  Text(
                    AppText.addToCart,
                    style: context.bodySmall.copyWith(
                      color: AppColors.primaryColor,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
