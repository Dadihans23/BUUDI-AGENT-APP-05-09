import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:six_cash/features/profile/controllers/profile_screen_controller.dart';
import 'package:six_cash/helper/price_converter.dart';
import 'package:six_cash/util/dimensions.dart';
import 'package:six_cash/util/styles.dart';

import 'package:six_cash/features/profile/widgets/usernameWidget.dart';


class BalanceWidget extends StatefulWidget {
  const BalanceWidget({Key? key}) : super(key: key);

  @override
  _BalanceWidgetState createState() => _BalanceWidgetState();
}

class _BalanceWidgetState extends State<BalanceWidget> {
  bool _isBalanceVisible = true; // État pour gérer la visibilité du solde

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProfileController>(
      builder: (profileController) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                profileController.profileModel != null
                    ? Text(
                        _isBalanceVisible
                            ? PriceConverter.convertPrice(
                                profileController.profileModel!.balance)
                            : '****',
                        style: rubikMedium.copyWith(
                          color: Colors.white,
                          letterSpacing: 2,
                          fontSize: Dimensions.fontSizeExtraLarge,
                        ),
                      )
                    : Text(
                        _isBalanceVisible
                            ? PriceConverter.convertPrice(0.0)
                            : '****',
                        style: rubikMedium.copyWith(
                          letterSpacing: 2,
                          color: Colors.white,
                          fontSize: Dimensions.fontSizeExtraLarge,
                        ),
                      ),
                
              ],
            ),
           
            Row(
              children: [
                 Text(
                    "SOLDE DISPONIBLE ",
                    style: rubikLight.copyWith(
                      color: Colors.white,
                    ),
                  ),
                IconButton(
                  icon: Icon(
                    _isBalanceVisible
                        ? Icons.visibility
                        : Icons.visibility_off,
                    color: Colors.white,
                  ),
                  onPressed: () {
                    setState(() {
                      _isBalanceVisible = !_isBalanceVisible; // Basculer l'état
                    });
                  },
                )
              ],
            ),
            const UserNameWidget(),

           
            
          ],
        );
      },
    );
  }
}



// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:six_cash/features/profile/controllers/profile_screen_controller.dart';
// import 'package:six_cash/helper/price_converter.dart';
// import 'package:six_cash/util/dimensions.dart';
// import 'package:six_cash/util/styles.dart';

// class BalanceWidget extends StatelessWidget {
//   const BalanceWidget({Key? key}) : super(key: key);


//   @override
//   Widget build(BuildContext context) {
//     return GetBuilder<ProfileController>(
//       builder: (profileController) {
//         return Column(
//           crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min,
//           children: [
//             profileController.profileModel != null ?
//             Text(
//               PriceConverter.convertPrice(profileController.profileModel!.balance),
//               style: rubikMedium.copyWith(
//                 color: Colors.white,
//                 fontSize: Dimensions.fontSizeExtraLarge,
//               ),
//             ) : Text(
//               PriceConverter.convertPrice(0.0),
//               style: rubikMedium.copyWith(
//                 color: Colors.white,
//                 fontSize: Dimensions.fontSizeExtraLarge,
//               ),
//             ),

//             const SizedBox(
//               height: Dimensions.paddingSizeExtraSmall,
//             ),

//             Text(
//               // 'available_balance'.tr,
//               "UV disponible",
//               style: rubikLight.copyWith(
//                 fontSize: Dimensions.fontSizeDefault,
//                 color: Colors.white,
//               ),
//             )
//           ],
//         );
//       }
//     );
//   }
// }
