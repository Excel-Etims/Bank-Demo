import 'package:flutter/material.dart';

class Transaction {
  final IconData icon;
  final Color iconColor;
  final String name;
  final String time;
  final String amount;
  final Color amountColor;
  final String type;

  Transaction({
    required this.icon,
    required this.iconColor,
    required this.name,
    required this.time,
    required this.amount,
    required this.amountColor,
    required this.type,
  });
}

class TransactionsPage extends StatefulWidget {
  const TransactionsPage({super.key});

  @override
  State<TransactionsPage> createState() => _TransactionsPageState();
}

class _TransactionsPageState extends State<TransactionsPage> {
  String selectedTab = 'All';

  final List<Transaction> allTransactions = [
    Transaction(
      icon: Icons.arrow_downward_outlined,
      iconColor: Colors.redAccent,
      name: 'Peter David',
      time: 'Yesterday, 8:30pm',
      amount: 'NGN 250.00',
      amountColor: Colors.redAccent,
      type: 'Expenses',
    ),
    Transaction(
      icon: Icons.arrow_upward_rounded,
      iconColor: Colors.greenAccent,
      name: 'Miracle Uduak',
      time: 'Today, 2:30am',
      amount: 'NGN 1000.00',
      amountColor: Colors.greenAccent,
      type: 'Income',
    ),
    Transaction(
      icon: Icons.arrow_downward_outlined,
      iconColor: Colors.redAccent,
      name: 'Dickson Peters',
      time: '8/21/25, 2:00pm',
      amount: 'NGN 10000.00',
      amountColor: Colors.redAccent,
      type: 'Expenses',
    ),
    Transaction(
      icon: Icons.arrow_upward_rounded,
      iconColor: Colors.greenAccent,
      name: 'Oracle Charles',
      time: '7/30/25, 1:56am',
      amount: 'NGN 2700.00',
      amountColor: Colors.greenAccent,
      type: 'Income',
    ),
    Transaction(
      icon: Icons.arrow_downward_outlined,
      iconColor: Colors.redAccent,
      name: 'Barin Henry',
      time: '8/24/25, 5:00pm',
      amount: 'NGN 10000.00',
      amountColor: Colors.redAccent,
      type: 'Expenses',
    ),
    Transaction(
      icon: Icons.arrow_upward_rounded,
      iconColor: Colors.greenAccent,
      name: 'Ukpong Samuel',
      time: 'Today, 2:30am',
      amount: 'NGN 1000.00',
      amountColor: Colors.greenAccent,
      type: 'Income',
    ),
    Transaction(
      icon: Icons.arrow_downward_outlined,
      iconColor: Colors.redAccent,
      name: 'Emem Edwards',
      time: '1/1/24, 12:00am',
      amount: 'NGN 5000.00',
      amountColor: Colors.redAccent,
      type: 'Expenses',
    ),
    Transaction(
      icon: Icons.arrow_upward_rounded,
      iconColor: Colors.greenAccent,
      name: 'Peace Lawrence',
      time: 'Today, 4:30am',
      amount: 'NGN 500.00',
      amountColor: Colors.greenAccent,
      type: 'Income',
    ),
  ];

  List<Transaction> getFilteredTransactions() {
    if (selectedTab == 'All') {
      return allTransactions;
    } else if (selectedTab == 'Income') {
      return allTransactions
          .where((transaction) => transaction.type == 'Income')
          .toList();
    } else if (selectedTab == 'Expenses') {
      return allTransactions
          .where((transaction) => transaction.type == 'Expenses')
          .toList();
    }
    return allTransactions;
  }

  Widget _buildTransactionItem({
    required IconData icon,
    required String name,
    required String time,
    required String amount,
    required Color? iconColor,
    required Color? amountColor,
    required String type,
  }) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(10),
      ),
      color: Colors.grey[50],
      child: ListTile(
        leading: Icon(icon, color: iconColor),
        title: Text(
          name,
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          time,
          style: TextStyle(fontSize: 10, fontWeight: FontWeight.normal),
        ),
        trailing: Text(amount, style: TextStyle(color: amountColor)),
      ),
    );
  }

  Widget _buildTabButton(String title, bool isSelected) {
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedTab = title;
        });
      },
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 5, horizontal: 15),
        decoration: BoxDecoration(
          color: isSelected ? Colors.blueAccent : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          title,
          style: TextStyle(
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            color: isSelected ? Colors.white : Colors.grey,
            fontSize: 12,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Transaction> filteredTransactions = getFilteredTransactions();

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 50, horizontal: 50),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Transaction List',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
              SizedBox(height: 10),
              Row(
                children: [
                  _buildTabButton('All', selectedTab == 'All'),
                  SizedBox(width: 30),
                  _buildTabButton('Income', selectedTab == 'Income'),
                  SizedBox(width: 30),
                  _buildTabButton('Expenses', selectedTab == 'Expenses'),
                ],
              ),
              SizedBox(height: 20),
              Expanded(
                child: ListView.separated(
                  itemBuilder: (context, index) {
                    final transaction = filteredTransactions[index];
                    return _buildTransactionItem(
                      icon: transaction.icon,
                      name: transaction.name,
                      time: transaction.time,
                      amount: transaction.amount,
                      iconColor: transaction.iconColor,
                      amountColor: transaction.amountColor,
                      type: transaction.type,
                    );
                  },
                  separatorBuilder: (context, index) => SizedBox(height: 10),
                  itemCount: filteredTransactions.length,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
