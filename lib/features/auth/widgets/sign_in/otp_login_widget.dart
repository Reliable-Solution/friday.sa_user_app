import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:friday_sa/common/widgets/custom_button.dart';
import 'package:friday_sa/common/widgets/custom_text_field.dart';
import 'package:friday_sa/features/auth/controllers/auth_controller.dart';
import 'package:friday_sa/features/auth/widgets/condition_check_box_widget.dart';
import 'package:friday_sa/features/auth/widgets/social_login_widget.dart';
import 'package:friday_sa/features/language/controllers/language_controller.dart';
import 'package:friday_sa/helper/responsive_helper.dart';
import 'package:friday_sa/helper/validate_check.dart';
import 'package:friday_sa/util/dimensions.dart';
import 'package:friday_sa/util/styles.dart';

import '../../../../helper/route_helper.dart';

class OtpLoginWidget extends StatelessWidget {
  const OtpLoginWidget({
    super.key,
    required this.phoneController,
    required this.phoneFocus,
    required this.onCountryChanged,
    required this.countryDialCode,
    required this.onClickLoginButton,
    this.socialEnable = false,
  });
  final TextEditingController phoneController;
  final FocusNode phoneFocus;
  final String? countryDialCode;
  final Function(CountryCode countryCode)? onCountryChanged;
  final Function() onClickLoginButton;
  final bool socialEnable;

  @override
  Widget build(BuildContext context) {
    bool isDesktop = ResponsiveHelper.isDesktop(context);
    return GetBuilder<AuthController>(
      builder: (authController) {
        return Padding(
          padding: EdgeInsets.symmetric(
            horizontal: isDesktop ? Dimensions.paddingSizeLarge : 0,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Align(
                alignment: Alignment.topLeft,
                child: Text(
                  'login'.tr,
                  style: robotoBold.copyWith(
                    fontSize: Dimensions.fontSizeExtraLarge,
                  ),
                ),
              ),
              const SizedBox(height: Dimensions.paddingSizeLarge),
              Directionality(
                textDirection: TextDirection.ltr, // or determine dynamically based on language

                child: CustomTextField(
                  titleText: 'xxx-xxx-xxxxx'.tr,
                  controller: phoneController,
                  focusNode: phoneFocus,
                  inputAction: TextInputAction.done,
                  inputType: TextInputType.phone,
                  isPhone: true,
                  forceLTR: true,
                  onCountryChanged: onCountryChanged,
                  countryDialCode:
                      countryDialCode ??
                      Get.find<LocalizationController>().locale.countryCode,
                  labelText: 'phone'.tr,
                  required: true,
                  validator: (value) => ValidateCheck.validateEmptyText(
                    value,
                    "please_enter_phone_number".tr,
                  ),
                ),
              ),
              const SizedBox(height: Dimensions.paddingSizeExtraLarge),
              InkWell(
                onTap: () => authController.toggleRememberMe(),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Checkbox(
                      activeColor: Theme.of(context).primaryColor,
                      visualDensity: const VisualDensity(
                        horizontal: -4,
                        vertical: -4,
                      ),
                      side: BorderSide(
                        color: Theme.of(context).brightness == Brightness.dark ? Colors.white.withValues(alpha: 0.35) : Colors.black.withValues(alpha: 0.3),
                        width: 1.5,
                      ),
                      checkColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(Dimensions.radiusSmall),
                      ),
                      value: authController.isActiveRememberMe,
                      onChanged: (bool? isChecked) =>
                          authController.toggleRememberMe(),
                    ),
                    const SizedBox(width: Dimensions.paddingSizeExtraSmall),
                    Text('remember_me'.tr, style: robotoRegular),
                  ],
                ),
              ),
              const SizedBox(height: Dimensions.paddingSizeExtraSmall),
              const ConditionCheckBoxWidget(forLogin: true, forSignUp: false),
              const SizedBox(height: Dimensions.paddingSizeLarge),
              CustomButton(
                buttonText: 'login'.tr,
                radius: Dimensions.radiusDefault,
                isBold: isDesktop ? false : true,
                isLoading: authController.isLoading,
                onPressed: onClickLoginButton,
                fontSize: isDesktop
                    ? Dimensions.fontSizeSmall
                    : Dimensions.fontSizeDefault,
              ),
              const SizedBox(height: Dimensions.paddingSizeLarge),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'do_not_have_account'.tr,
                    style: robotoRegular.copyWith(
                      color: Theme.of(context).hintColor,
                    ),
                  ),
                  InkWell(
                    onTap: authController.isLoading
                        ? null
                        : () {
                      Get.toNamed(RouteHelper.getSignUpRoute());
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(
                        Dimensions.paddingSizeExtraSmall,
                      ),
                      child: Text(
                        'sign_up'.tr,
                        style: robotoMedium.copyWith(
                          color: Theme.of(context).primaryColor,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              socialEnable
                  ? const SocialLoginWidget(onlySocialLogin: false)
                  : const SizedBox(),
              socialEnable && isDesktop
                  ? const SizedBox(height: Dimensions.paddingSizeLarge)
                  : const SizedBox(),
              !socialEnable ? const SizedBox(height: 100) : const SizedBox(),

            ],
          ),
        );
      },
    );
  }
}
