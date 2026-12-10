import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:friday_sa/common/widgets/custom_button.dart';
import 'package:friday_sa/helper/route_helper.dart';
import 'package:friday_sa/util/dimensions.dart';
import 'package:friday_sa/util/styles.dart';

class SessionExpiredDialog extends StatelessWidget {
  const SessionExpiredDialog({super.key});

  void _continueAsGuest() {
    Get.back();
    final String currentRoute = Get.currentRoute;
    final bool isAlreadyOnDashboard = currentRoute.isEmpty ||
        currentRoute == '/' ||
        currentRoute.startsWith('/?') ||
        currentRoute.contains('DashboardScreen') ||
        currentRoute.startsWith(RouteHelper.initial);

    if (!isAlreadyOnDashboard) {
      Get.offAllNamed(RouteHelper.getInitialRoute());
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isArabic = Get.locale?.languageCode == 'ar';
    final theme = Theme.of(context);

    final String title = isArabic
        ? 'تم تسجيل الدخول من جهاز آخر'
        : 'Logged In on Another Device';

    final String message = isArabic
        ? 'تم تسجيل الدخول إلى حسابك من هاتف آخر. للحفاظ على أمان حسابك، يرجى تسجيل الدخول مرة أخرى للمتابعة.'
        : 'Your account was accessed from another phone. To keep your account secure, please log in again to continue.';

    final String loginButtonText = isArabic ? 'تسجيل الدخول' : 'Log In';
    final String guestButtonText = isArabic ? 'المتابعة كضيف' : 'Continue as Guest';

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
      ),
      elevation: 10,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      backgroundColor: theme.cardColor,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
        constraints: const BoxConstraints(maxWidth: 380),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Top close button
            Align(
              alignment: isArabic ? Alignment.topLeft : Alignment.topRight,
              child: InkWell(
                onTap: _continueAsGuest,
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: theme.disabledColor.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.close_rounded,
                    size: 18,
                    color: theme.textTheme.bodyMedium?.color?.withValues(alpha: 0.6),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 8),

            // Friendly Icon in soft dual-color container
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: theme.primaryColor.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Container(
                  width: 58,
                  height: 58,
                  decoration: BoxDecoration(
                    color: theme.primaryColor.withValues(alpha: 0.2),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.devices_rounded,
                    size: 32,
                    color: theme.primaryColor,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // User-friendly Title
            Text(
              title,
              style: robotoBold.copyWith(
                fontSize: Dimensions.fontSizeExtraLarge,
                color: theme.textTheme.bodyLarge?.color,
                fontWeight: FontWeight.w700,
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 10),

            // Polite, friendly explanation
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text(
                message,
                style: robotoRegular.copyWith(
                  fontSize: Dimensions.fontSizeDefault,
                  color: theme.disabledColor,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
            ),

            const SizedBox(height: 24),

            // Primary: Log In Button
            CustomButton(
              buttonText: loginButtonText,
              onPressed: () {
                Get.back();
                Get.toNamed(RouteHelper.getSignInRoute(RouteHelper.main));
              },
              radius: 12,
              height: 48,
            ),

            const SizedBox(height: 10),

            // Secondary: Continue as Guest Button (Redirects to HomeScreen safely)
            SizedBox(
              width: double.infinity,
              height: 44,
              child: TextButton(
                onPressed: _continueAsGuest,
                style: TextButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  guestButtonText,
                  style: robotoMedium.copyWith(
                    color: theme.disabledColor,
                    fontSize: Dimensions.fontSizeDefault,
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
