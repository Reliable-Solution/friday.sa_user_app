import 'package:get/get.dart';
import 'package:friday_sa/util/dimensions.dart';
import 'package:friday_sa/util/styles.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    this.onPressed,
    required this.buttonText,
    this.transparent = false,
    this.margin,
    this.width,
    this.height,
    this.fontSize,
    this.radius = 10,
    this.icon,
    this.color,
    this.textColor,
    this.isLoading = false,
    this.isBold = true,
    this.maxLines,
    this.overflow,
  });
  final Function()? onPressed;
  final String buttonText;
  final bool transparent;
  final EdgeInsets? margin;
  final double? height;
  final double? width;
  final double? fontSize;
  final double radius;
  final IconData? icon;
  final Color? color;
  final Color? textColor;
  final bool isLoading;
  final bool isBold;
  final int? maxLines;
  final TextOverflow? overflow;

  @override
  Widget build(BuildContext context) {
    final ButtonStyle flatButtonStyle = TextButton.styleFrom(
      backgroundColor: onPressed == null
          ? Theme.of(context).disabledColor
          : transparent
          ? Colors.transparent
          : color ?? Theme.of(context).primaryColor,
      minimumSize: Size(
        width != null ? width! : Dimensions.webMaxWidth,
        height != null ? height! : 50,
      ),
      padding: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radius),
      ),
    );

    return Center(
      child: SizedBox(
        width: width ?? Dimensions.webMaxWidth,
        child: Padding(
          padding: margin == null ? const EdgeInsets.all(0) : margin!,
          child: TextButton(
            onPressed: isLoading
                ? null
                : () {
                    if (onPressed != null) {
                      onPressed?.call();
                    }
                  },
            style: flatButtonStyle,
            child: isLoading
                ? Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(
                          height: 15,
                          width: 15,
                          child: CircularProgressIndicator(
                            valueColor: AlwaysStoppedAnimation<Color>(
                              Colors.white,
                            ),
                            strokeWidth: 2,
                          ),
                        ),
                        const SizedBox(width: Dimensions.paddingSizeSmall),
                        Text(
                          'loading'.tr,
                          style: robotoMedium.copyWith(color: Colors.white),
                        ),
                      ],
                    ),
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      icon != null
                          ? Padding(
                              padding: const EdgeInsets.only(
                                right: Dimensions.paddingSizeExtraSmall,
                              ),
                              child: Icon(
                                icon,
                                color: transparent
                                    ? Theme.of(context).primaryColor
                                    : Theme.of(context).cardColor,
                              ),
                            )
                          : const SizedBox(),
                      Flexible(
                        child: Text(
                          buttonText,
                          textAlign: TextAlign.center,
                          maxLines: maxLines,
                          overflow: overflow,
                          style: isBold
                              ? robotoBold.copyWith(
                                  color:
                                      textColor ??
                                      (transparent
                                          ? Theme.of(context).primaryColor
                                          : Colors.white),
                                  fontSize:
                                      fontSize ?? Dimensions.fontSizeLarge,
                                )
                              : robotoRegular.copyWith(
                                  color:
                                      textColor ??
                                      (transparent
                                          ? Theme.of(context).primaryColor
                                          : Colors.white),
                                  fontSize:
                                      fontSize ?? Dimensions.fontSizeLarge,
                                ),
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}
