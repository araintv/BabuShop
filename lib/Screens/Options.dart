
import 'package:flutter/material.dart';
import 'package:shop/Screens/BankOnlines.dart';
import 'package:shop/Screens/DuePayment.dart';
import 'package:shop/Screens/GeneraLedger.dart';
import 'package:shop/Screens/GudBill.dart';
import 'package:shop/Screens/RecentRecord.dart';
import 'package:shop/Screens/TodayCB.dart';
import 'package:shop/Screens/khata.dart';
import 'package:shop/Services/Methods.dart';
import 'package:shop/Widgets/BankBalanceWidget.dart';
import 'package:shop/Widgets/Button.dart';

class OptionsScreen extends StatefulWidget {
  const OptionsScreen({super.key});

  @override
  State<OptionsScreen> createState() => _OptionsScreenState();
}

class _OptionsScreenState extends State<OptionsScreen> {
  final Methods methods = Methods();

  late Map<String, double> accountBalances =
      methods.getInitialAccountBalances();

  final List<Map<String, dynamic>> options = [];

  @override
  void initState() {
    super.initState();
    fetchBalances();
  }

  Future<void> fetchBalances() async {
    final balances = await methods.fetchBalances(accountBalances.keys.toSet());

    if (!mounted) return;

    setState(() => accountBalances = balances);
  }

  void navigate(Widget screen) {
    methods.navigateTo(context, screen);
  }

@override
Widget build(BuildContext context) {
  final screens = [
    ('Today Cash Book', const Todaycb()),
    ('General Ledger', const DailyCashBook()),
    ('Gud Bill', const GudBillScreen()),
    ('Recent Shipped', const RecentRecordScreen()),
    ('Khata Accounts', const KhataScreen()),
    ('Due Payment', const DuePaymentScreen()),
    ('Bank Onlines', const BankOnlines()),
  ];

  return Scaffold(
    backgroundColor: Colors.white,
    body: SafeArea(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;

          final columns = width >= 900
              ? 4
              : width >= 550
                  ? 3
                  : 2;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                // Image / Slogan
                methods.showSlogan(context),

                const SizedBox(height: 15),

                // Buttons
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: screens.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: columns,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    mainAxisExtent: 60,
                  ),
                  itemBuilder: (context, index) {
                    final (title, screen) = screens[index];

                    return Button_Widget(
                      context,
                      title,
                      Colors.black,
                      () => navigate(screen),
                    );
                  },
                ),

                const SizedBox(height: 20),

                // Banking Balances - Always at bottom
                AccountBalanceGrid(
                  accountBalances: accountBalances,
                  onRefresh: fetchBalances,
                ),
              ],
            ),
          );
        },
      ),
    ),
  );
}

}
