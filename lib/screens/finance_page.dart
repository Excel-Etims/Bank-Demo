import 'package:flutter/material.dart';

class SavingsData {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final String amount;

  SavingsData({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.amount,
  });
}

class LoanData {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final String amount;

  LoanData({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.amount,
  });
}

class FinancePage extends StatefulWidget {
  const FinancePage({super.key});

  @override
  State<FinancePage> createState() => _FinancePageState();
}

class _FinancePageState extends State<FinancePage> {
  final List<SavingsData> savings = [
    SavingsData(
      icon: Icons.wallet,
      iconColor: Colors.greenAccent,
      title: 'Wallet',
      subtitle:
          'You can now deposit this amount in OWealth and earn daily interests.',
      amount: 'NGN 990.00',
    ),
    SavingsData(
      icon: Icons.trending_up,
      iconColor: Colors.greenAccent,
      title: 'OWealth',
      subtitle: 'Your daily returns, you can withdraw at any time',
      amount: 'NGN 4,170.00',
    ),
    SavingsData(
      icon: Icons.track_changes,
      iconColor: Colors.greenAccent,
      title: 'Targets',
      subtitle: 'Save daily, weekly, or monthly towards your goal.',
      amount: 'NGN 897.28',
    ),
    SavingsData(
      icon: Icons.security,
      iconColor: Colors.greenAccent,
      title: 'SafeBox',
      subtitle: 'Your daily, weekly or monthly automatic savings.',
      amount: 'NGN 2,000.00',
    ),
    SavingsData(
      icon: Icons.lock,
      iconColor: Colors.greenAccent,
      title: 'Fixed',
      subtitle: 'Plans 0',
      amount: '₦0.00',
    ),
    SavingsData(
      icon: Icons.savings,
      iconColor: Colors.greenAccent,
      title: 'Spend & Save',
      subtitle: 'Total Interest: ₦122.31',
      amount: '₦1,620.00',
    ),
    SavingsData(
      icon: Icons.assessment,
      iconColor: Colors.greenAccent,
      title: 'Savings Report',
      subtitle: 'Check out your savings journey so far',
      amount: '0.00',
    ),
  ];

  final List<LoanData> loans = [
    LoanData(
      icon: Icons.attach_money,
      iconColor: Colors.greenAccent,
      title: 'Quick Loans',
      subtitle: 'Get an instant loan for urgent needs.',
      amount: 'NGN 150,000.00',
    ),
    LoanData(
      icon: Icons.credit_card,
      iconColor: Colors.greenAccent,
      title: 'Credit Line',
      subtitle: 'An open credit line for your business.',
      amount: 'NGN 250,000.00',
    ),
    LoanData(
      icon: Icons.home_filled,
      iconColor: Colors.greenAccent,
      title: 'Mortgage',
      subtitle: 'Apply for a loan to buy your dream home.',
      amount: 'NGN 1,000,000.00',
    ),
  ];

  Widget _buildContainer({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
    required String amount,
  }) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.grey[100],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: iconColor),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          Expanded(
            child: Text(
              subtitle,
              style: TextStyle(fontSize: 8, fontWeight: FontWeight.normal),
            ),
          ),
          Spacer(),
          Text(
            amount,
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        body: Padding(
          padding: EdgeInsets.symmetric(vertical: 50, horizontal: 50),
          child: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Finance',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                Text(
                  'from BlueRidge Microfinance Bank',
                  style: TextStyle(fontSize: 10, fontWeight: FontWeight.normal),
                ),
                SizedBox(height: 10),
                TabBar(
                  tabs: [
                    Tab(text: 'Savings'),
                    Tab(text: 'Loans'),
                  ],
                ),
                SizedBox(height: 10),
                Expanded(
                  child: TabBarView(
                    children: [
                      GridView.count(
                        crossAxisCount: 2,
                        mainAxisSpacing: 15,
                        crossAxisSpacing: 15,
                        children: savings.map((data) {
                          return _buildContainer(
                            icon: data.icon,
                            iconColor: data.iconColor,
                            title: data.title,
                            subtitle: data.subtitle,
                            amount: data.amount,
                          );
                        }).toList(),
                      ),
                      GridView.count(
                        crossAxisCount: 2,
                        crossAxisSpacing: 15,
                        mainAxisSpacing: 15,
                        children: loans.map((data) {
                          return _buildContainer(
                            icon: data.icon,
                            iconColor: data.iconColor,
                            title: data.title,
                            subtitle: data.subtitle,
                            amount: data.amount,
                          );
                        }).toList(),
                      ),
                    ],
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
