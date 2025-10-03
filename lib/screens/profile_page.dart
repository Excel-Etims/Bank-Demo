import 'package:flutter/material.dart';
import 'package:review/screens/edit_profile.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  Widget _buildProfile(IconData icon, String title) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        trailing: Icon(Icons.arrow_forward),
        onTap: () {
          Widget nextPage;

          if (title == 'Edit Profile') {
            nextPage = EditProfile();
          } else {
            return;
          }

          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => nextPage),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 100, horizontal: 50),
          child: Center(
            child: Column(
              children: [
                CircleAvatar(
                  radius: 70,
                  backgroundImage: AssetImage('images/Ex.jpg'),
                ),
                SizedBox(height: 5),
                Text(
                  'Excel Etims',
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                ),
                Text('exceletims@gmail.com'),
                SizedBox(height: 20),
                _buildProfile(Icons.person, 'Edit Profile'),
                SizedBox(height: 5),
                _buildProfile(Icons.wallet, 'Payment Method'),
                SizedBox(height: 5),
                _buildProfile(Icons.language, 'Language'),
                SizedBox(height: 5),
                _buildProfile(Icons.history, 'Order History'),
                SizedBox(height: 5),
                _buildProfile(Icons.person_add, 'Invite Friends'),
                SizedBox(height: 5),
                _buildProfile(Icons.help, 'Help Center'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
