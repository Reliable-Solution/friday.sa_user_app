import 'package:flutter/services.dart';
import 'package:friday_sa/api/api_checker.dart';
import 'package:friday_sa/util/dimensions.dart';
import 'package:friday_sa/util/images.dart';
import 'package:friday_sa/util/styles.dart';
import 'package:friday_sa/common/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pointer_interceptor/pointer_interceptor.dart';

class NetworkErrorDialog extends StatefulWidget {
  const NetworkErrorDialog({
    super.key,
    required this.isSlowInternet,
    this.onRetry,
  });
  final bool isSlowInternet;
  final Function? onRetry;

  @override
  State<NetworkErrorDialog> createState() => _NetworkErrorDialogState();
}

class _NetworkErrorDialogState extends State<NetworkErrorDialog> {
  bool _isChecking = false;
  bool _hasFailedRetry = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(Dimensions.radiusLarge),
      ),
      insetPadding: const EdgeInsets.symmetric(horizontal: 28),
      elevation: 8,
      clipBehavior: Clip.antiAliasWithSaveLayer,
      child: PointerInterceptor(
        child: SizedBox(
          width: 400,
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Icon Circle
                    Container(
                      height: 84,
                      width: 84,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: widget.isSlowInternet
                            ? Colors.orange.withValues(alpha: 0.12)
                            : Colors.red.withValues(alpha: 0.08),
                      ),
                      child: Image.asset(
                        widget.isSlowInternet ? Images.warning : Images.noInternet,
                        width: 52,
                        height: 52,
                        color: widget.isSlowInternet
                            ? Colors.orange
                            : theme.primaryColor,
                      ),
                    ),
                    const SizedBox(height: Dimensions.paddingSizeLarge),

                    // Title
                    Text(
                      widget.isSlowInternet
                          ? 'slow_connection'.tr
                          : 'no_connection'.tr,
                      textAlign: TextAlign.center,
                      style: robotoBold.copyWith(
                        fontSize: Dimensions.fontSizeExtraLarge,
                        color: widget.isSlowInternet ? Colors.orange : Colors.red,
                      ),
                    ),
                    const SizedBox(height: Dimensions.paddingSizeSmall),

                    // Subtitle / Feedback
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 250),
                      child: Text(
                        key: ValueKey(_hasFailedRetry ? 'failed' : 'normal'),
                        widget.isSlowInternet
                            ? 'it_seems_your_internet_is_slow'.tr
                            : 'no_internet_connection_description'.tr,
                        style: robotoRegular.copyWith(
                          fontSize: Dimensions.fontSizeDefault,
                          color: _hasFailedRetry
                              ? Colors.red.shade700
                              : theme.disabledColor,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(height: Dimensions.paddingSizeExtraLarge),

                    // Retry Button
                    CustomButton(
                      isLoading: _isChecking,
                      buttonText: 'retry'.tr,
                      onPressed: () async {
                        setState(() {
                          _isChecking = true;
                          _hasFailedRetry = false;
                        });
                        try {
                          bool isConnected = await ApiChecker.isReallyConnected();
                          if (!isConnected) {
                            HapticFeedback.lightImpact();
                            if (mounted) {
                              setState(() {
                                _isChecking = false;
                                _hasFailedRetry = true;
                              });
                            }
                            return;
                          }
                        } catch (_) {}
                        if (mounted) {
                          setState(() => _isChecking = false);
                        }
                        Get.back();
                        if (widget.onRetry != null) {
                          widget.onRetry!();
                        }
                      },
                      radius: Dimensions.radiusDefault,
                      height: 48,
                    ),
                  ],
                ),
              ),

              // Dismiss / Close Button
              Positioned(
                top: 12,
                right: 12,
                child: IconButton(
                  icon: Icon(
                    Icons.close_rounded,
                    size: 20,
                    color: theme.disabledColor,
                  ),
                  onPressed: () => Get.back(),
                  splashRadius: 18,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
