import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:six_cash/common/enums/hero_tag_enum.dart';
import 'package:six_cash/common/widgets/hero_dialogue_route_widget.dart';
import 'package:six_cash/common/widgets/qr_code_popup_widget.dart';
import 'package:six_cash/features/profile/controllers/profile_screen_controller.dart';
import 'package:six_cash/util/dimensions.dart';
import 'package:six_cash/util/images.dart';
import 'package:six_cash/helper/tween_helper.dart';

class QrCodeButtonWidget extends StatelessWidget {
  const QrCodeButtonWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProfileController>(
      builder: (profileController) {
        if (profileController.profileModel?.qrCode == null) {
          return const SizedBox.shrink(); // Ne rien afficher si pas de QR
        }

        return GestureDetector(
          onTap: () => Navigator.of(context).push(
            HeroDialogRouteWidget(
              builder: (_) => QrCodePopupWidget(
                qrCode: profileController.profileModel!.qrCode!,
              ),
            ),
          ),
          child: Hero(
            tag: HeroTag.qrCode,
            createRectTween: (begin, end) =>
                TweenHelper(begin: begin, end: end),
            child: Container(
              width: Get.width * 0.45,
              height: Get.width * 0.45,
              padding: EdgeInsets.all(Get.width * 0.025),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Theme.of(context).cardColor,
              ),
              child: profileController.profileModel != null
                  ? SvgPicture.string(
                      profileController.profileModel!.qrCode!,
                      height: Dimensions.paddingSizeLarge,
                      width: Dimensions.paddingSizeLarge,
                    )
                  : SizedBox(
                      height: Dimensions.paddingSizeLarge,
                      width: Dimensions.paddingSizeLarge,
                      child: Image.asset(Images.qrCode),
                    ),
            ),
          ),
        );
      },
    );
  }
}
