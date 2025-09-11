import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:six_cash/features/profile/controllers/profile_screen_controller.dart';
import 'package:six_cash/util/dimensions.dart';
import 'package:six_cash/util/styles.dart';

class UserNameWidget extends StatelessWidget {
  const UserNameWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProfileController>(
      builder: (profileController) {
        if (profileController.profileModel == null) {
          return const SizedBox.shrink(); // rien afficher si pas encore chargé
        }

        return SizedBox(
          width: MediaQuery.of(context).size.width * 0.8,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal:0),
            child: Row(
              children: [
                Text(
                  '${profileController.profileModel!.fName}  ',
                  style: rubikMedium.copyWith(
                    color: Colors.blueAccent,
                    fontSize: Dimensions.fontSizeLarge,
                    
                  ),
                  textAlign: TextAlign.start,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                 Text("||" ,
                 style: rubikMedium.copyWith(
                    color: Colors.white,
                    fontSize: Dimensions.fontSizeLarge,
                    
                  ),
                  textAlign: TextAlign.start,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  ) ,
                 Text(
                  ' ${profileController.profileModel!.lName}',
                  style: rubikMedium.copyWith(
                    color: Colors.blueAccent,
                    fontSize: Dimensions.fontSizeLarge,
                    
                  ),
                  textAlign: TextAlign.start,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
