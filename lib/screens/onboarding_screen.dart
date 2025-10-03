import 'package:flutter/material.dart';
import 'package:review/form_validation/signup.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    final bool isMobile = screenWidth < 600;

    final double imageSize = isMobile ? 250 : 500;
    final double textFontSize = isMobile ? 30 : 50;
    final double subtitleFontSize = isMobile ? 20 : 35;

    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 200, horizontal: 50),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: imageSize,
                    height: imageSize,
                    child: Image(image: AssetImage('images/sh.png')),
                  ),
                  Text(
                    'Ready to Dive?',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: textFontSize,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Are you sure about what you are about to do the buttons you are about to click and where it will land you?',
                    style: TextStyle(fontSize: subtitleFontSize),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 50),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Signup()),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)
                      ),
                      backgroundColor: Colors.blueAccent,
                      foregroundColor: Colors.white,
                      minimumSize: Size.fromHeight(50),
                    ),
                    child: Text('Get Started'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
