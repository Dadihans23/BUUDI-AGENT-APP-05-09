import 'package:expandable_bottom_sheet/expandable_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:six_cash/features/home/controllers/banner_controller.dart';
import 'package:six_cash/features/notification/controllers/notification_controller.dart';
import 'package:six_cash/features/profile/controllers/profile_screen_controller.dart';
import 'package:six_cash/features/requested_money/controllers/requested_money_controller.dart';
import 'package:six_cash/features/splash/controllers/splash_controller.dart';
import 'package:six_cash/features/transaction_money/controllers/transaction_controller.dart';
import 'package:six_cash/features/history/controllers/transaction_history_controller.dart';
import 'package:six_cash/features/home/controllers/websitelink_controller.dart';
import 'package:six_cash/features/home/widgets/home_appbar_widget.dart';
import 'package:six_cash/features/home/widgets/expandable_contant_widget.dart';
import 'package:six_cash/features/home/widgets/persistent_header_widget.dart';
import 'package:six_cash/features/home/widgets/theme_one_widget.dart';

import '../widgets/linked_website_widget.dart';
import 'package:six_cash/features/history/domain/models/transaction_model.dart';



import 'package:six_cash/features/history/screens/commission.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  @override
  void initState() {
    _loadData(context, false);
    super.initState();
    _loadTransactions();

  }

  @override
  Widget build(BuildContext context) {

    final TransactionHistoryController transactionHistoryController = Get.find<TransactionHistoryController>();
    final List<Transactions> transactionsList = transactionHistoryController.transactionModel?.transactions ?? [];

    return  Scaffold(
      appBar: const HomeAppbarWidget(),
      body: ExpandableBottomSheet(
          enableToggle: true,
          background: RefreshIndicator(
            onRefresh: () async {
              await _loadData(context, true);
            },
             child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: [
                ThemeOneWidget(),
                const SizedBox(height: 10),
                AgentCommissionSumView(transactionsList: transactionsList),
                const SizedBox(height: 80),
              ],
            ),
               
          ),

          persistentContentHeight: 70,
          persistentHeader: const PersistentHeaderWidget(),
          expandableContent: const ExpandableContentWidget()
      ),
    );
  }
  Future<void> _loadTransactions() async {
    final transactionHistoryController = Get.find<TransactionHistoryController>();
    if (transactionHistoryController.transactionModel == null) {
      await transactionHistoryController.getTransactionList(1);
    }
  }

  Future<void> _loadData(BuildContext context, bool reload) async {
    final TransactionHistoryController transactionHistoryController = Get.find<TransactionHistoryController>();

    if(reload){
      Get.find<SplashController>().getConfigData();
    }
    Get.find<ProfileController>().profileData(reload: reload);
    Get.find<BannerController>().getBannerList(reload);
    Get.find<RequestedMoneyController>().getRequestedMoneyList(reload: reload);

    if(transactionHistoryController.transactionModel == null || reload) {
      try {
        await transactionHistoryController.getTransactionList(1, isUpdate: reload);
        
        // Vérification que le widget est toujours monté avant setState
        if (mounted) {
          setState(() {
            print("jai refresh ho");
          });
        }
      } catch (e) {
        debugPrint('Erreur lors du chargement des transactions: $e');
        // Gestion d'erreur sans setState
      }
    }

    Get.find<WebsiteLinkController>().getWebsiteList(reload: reload);
    Get.find<NotificationController>().getNotificationList(reload);
  }


}

