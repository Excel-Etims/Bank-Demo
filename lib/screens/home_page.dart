import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final bool isMobile = screenWidth < 600;
    final double containerWidth = isMobile ? 400 : 2000;

    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 50, horizontal: 50),
            child: Column(
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      backgroundImage: AssetImage('Images/Ex.jpg'),
                      radius: 20,
                    ),
                    SizedBox(width: 10),
                    Text('Hello, \nExcel Etims',),
                    Spacer(),
                    IconButton(
                      onPressed: () {},
                      icon: Icon(Icons.notifications),
                    ),
                    IconButton(onPressed: () {}, icon: Icon(Icons.settings)),
                  ],
                ),
                SizedBox(height: 30),
                SizedBox(
                  width: containerWidth,
                  height: 200,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.blueAccent,
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                ),
                SizedBox(height: 30),
                Row(
                  children: [
                    Text(
                      'Top Services',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildServiceItem(Icons.send, 'Send Money'),
                        _buildServiceItem(Icons.call, 'Buy airtime'),
                        _buildServiceItem(Icons.wifi, 'Buy data'),
                        _buildServiceItem(Icons.power, 'Electricity'),
                      ],
                    ),
                    SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildServiceItem(Icons.receipt, 'Pay bills'),
                        _buildServiceItem(
                          Icons.currency_exchange,
                          'Foreign currency',
                        ),
                        _buildServiceItem(Icons.local_mall, 'Lifestyle'),
                        _buildServiceItem(Icons.more_horiz, 'More'),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 30),
                Row(
                  children: [
                    Text(
                      'Quick transfer',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      ' - Beneficiary',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildBeneficiaryItem('Images/Mi.jpg', 'Miracle'),
                    _buildBeneficiaryItem('Images/Pe.jpg', 'Peter'),
                    _buildBeneficiaryItem('Images/Dic.jpg', 'Dickson'),
                    _buildBeneficiaryItem('Images/Ora.jpg', 'Oracle'),
                  ],
                ),
                SizedBox(height: 30),
                Row(
                  children: [
                    Text(
                      'Recent transactions',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    TextButton(
                      onPressed: () {},
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            'See all',
                            style: TextStyle(color: Colors.redAccent),
                          ),
                          SizedBox(width: 5),
                          Icon(
                            Icons.arrow_forward,
                            size: 16,
                            color: Colors.redAccent,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Widget _buildServiceItem(IconData icon, String label) {
  return Column(
    children: [
      Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: Colors.blueAccent, size: 30),
      ),
      SizedBox(height: 10),
      Text(label, style: TextStyle(fontSize: 12), textAlign: TextAlign.center),
    ],
  );
}

Widget _buildBeneficiaryItem(String imagePath, String name) {
  return Column(
    children: [
      CircleAvatar(backgroundImage: AssetImage(imagePath), radius: 25),
      SizedBox(height: 10),
      Text(name, style: TextStyle(fontSize: 12), textAlign: TextAlign.center),
    ],
  );
}
