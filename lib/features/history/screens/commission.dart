
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:six_cash/features/language/controllers/localization_controller.dart';
import 'package:six_cash/features/history/domain/models/transaction_model.dart';
import 'package:six_cash/helper/date_converter.dart';
import 'package:six_cash/helper/price_converter.dart';
import 'package:six_cash/util/app_constants.dart';
import 'package:six_cash/util/color_resources.dart';
import 'package:six_cash/util/dimensions.dart';
import 'package:six_cash/util/images.dart';
import 'package:six_cash/util/styles.dart';

import 'package:flutter/material.dart';

class AgentCommissionSumView extends StatefulWidget {
  final List<Transactions> transactionsList;

  AgentCommissionSumView({Key? key, required this.transactionsList}) : super(key: key);

  @override
  _AgentCommissionSumViewState createState() => _AgentCommissionSumViewState();
}

class _AgentCommissionSumViewState extends State<AgentCommissionSumView> {
  String selectedFilter = "Aujourdhui";

  // Méthode pour filtrer les transactions par plage de dates
  List<Transactions> _filterTransactions(String filter) {
    DateTime now = DateTime.now();
    DateTime startDate;
    DateTime? endDate;

    switch (filter) {
      case "Aujourdhui":
        startDate = DateTime(now.year, now.month, now.day);
        endDate = now;
        break;
      case "Hier":
        startDate = DateTime(now.year, now.month, now.day).subtract(Duration(days: 1));
        endDate = DateTime(now.year, now.month, now.day);
        break;
      case "Avant-hier":
        startDate = DateTime(now.year, now.month, now.day).subtract(Duration(days: 2));
        endDate = DateTime(now.year, now.month, now.day).subtract(Duration(days: 1));
        break;
      case "7 Derniers Jours":
        startDate = now.subtract(Duration(days: 7));
        endDate = now;
        break;
      case "Mois":
        startDate = DateTime(now.year, now.month, 1);
        endDate = now;
        break;
      default:
        startDate = DateTime(1970);
        endDate = now;
    }

    return widget.transactionsList.where((transaction) {
      DateTime? transactionTime = transaction.createdAt != null
          ? DateTime.parse(transaction.createdAt!)
          : null;
      return transactionTime != null &&
          transactionTime.isAfter(startDate) &&
          transactionTime.isBefore(endDate!);
    }).toList();
  }

  // Méthode pour calculer les commissions en fonction du type et du filtre
  double _calculateAgentCommissionSumForType(String transactionType) {
    List<Transactions> filteredList = _filterTransactions(selectedFilter)
        .where((transaction) => transaction.transactionType == transactionType)
        .toList();

    List<Transactions> agentCommissionList = _filterTransactions(selectedFilter)
        .where((transaction) => transaction.transactionType == AppConstants.agentCommission)
        .toList();

    double sum = 0.0;

    for (var transaction in filteredList) {
      DateTime? transactionTime = transaction.createdAt != null ? DateTime.parse(transaction.createdAt!) : null;

      var nearbyTransaction = agentCommissionList.firstWhere(
        (agentTransaction) {
          DateTime? agentTime = agentTransaction.createdAt != null
              ? DateTime.parse(agentTransaction.createdAt!)
              : null;

          if (transactionTime != null &&
              agentTime != null &&
              (transactionTime.difference(agentTime).inSeconds).abs() < 5) {
            return true;
          }
          return false;
        },
        orElse: () => Transactions(transactionType: '', createdAt: '', credit: 0.0),
      );

      sum += nearbyTransaction.credit ?? 0.0;
    }

    return sum;
  }

  double _calculateTotalAgentCommission() {
    double commissionOnCashIn = _calculateAgentCommissionSumForType(AppConstants.cashIn);
    double commissionOnCashOut = _calculateAgentCommissionSumForType(AppConstants.cashOut);

    return commissionOnCashIn + commissionOnCashOut;
  }

  @override
  Widget build(BuildContext context) {
    //  for (var transaction in widget.transactionsList) {
    //   print('Transaction: ${transaction.transactionType}, Montant: ${transaction.credit}, Date: ${transaction.createdAt}');
    // }

    double commissionOnCashin = _calculateAgentCommissionSumForType(AppConstants.cashIn);
    double commissionOnCashout = _calculateAgentCommissionSumForType(AppConstants.cashOut);
    double totalAgentCommission = _calculateTotalAgentCommission();

    return Column(
      children: [
        // Dropdown pour choisir le filtre
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: DropdownButton<String>(
            value: selectedFilter,
            items: ["Aujourdhui", "Hier", "Avant-hier", "7 Derniers Jours", "Mois"]
                .map((filter) => DropdownMenuItem(value: filter, child: Text(filter)))
                .toList(),
            onChanged: (value) {
              setState(() {
                selectedFilter = value!;
              });
            },
          ),
        ),
        // UI des commissions
        _buildCommissionCard( Icons.add_home,"Commissions Dépot", commissionOnCashin, Colors.green , ),
        _buildCommissionCard(Icons.logout,"Commissions Rétrait", commissionOnCashout, Colors.pink.shade200),
        _buildCommissionCard( Icons.home,"Commissions Total", totalAgentCommission, Colors.orange),
      ],
    );
  }

  Widget _buildCommissionCard( IconData icon ,String title, double amount, Color color) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 5, horizontal: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        color: color,
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            Icon(icon, size: 35),
            SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                      fontSize: 18,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      letterSpacing: -1.5,
                      fontStyle: FontStyle.italic),
                ),
                Text(
                  '${amount.toStringAsFixed(2)} FCFA',
                  style: TextStyle(
                      fontSize: 20, color: Colors.white, fontWeight: FontWeight.w700, letterSpacing: -1.5),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}



