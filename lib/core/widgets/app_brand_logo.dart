import 'package:flutter/material.dart';
import 'package:zuno_admin_dashboard/core/resources/images/app_images.dart';
import 'package:zuno_admin_dashboard/core/resources/strings/app_strings.dart';
import 'package:zuno_admin_dashboard/core/theme/app_colors.dart';
import 'package:zuno_admin_dashboard/core/utils/app_utils.dart';

class AppBrandLogo extends StatelessWidget {
  const AppBrandLogo({super.key, required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: AppUtils.radiusSmall,
      ),
      child: Image.asset(
        AppImages.logo,
        width: size,
        height: size,
        fit: BoxFit.cover,
        filterQuality: FilterQuality.medium,
        semanticLabel: AppStrings.appName,
        errorBuilder: (_, _, _) => const SizedBox.shrink(),
      ),
    );
  }
}
