import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:whatsapp_clone_responsive/commons/utils/customButton.dart';
import 'package:whatsapp_clone_responsive/features/auth/screens/Loginscreen.dart';
import 'package:whatsapp_clone_responsive/widgets/colors_.dart';

class Landing_screen extends StatelessWidget {
  const Landing_screen({super.key});

  void navigatetoLoginscreen(BuildContext context) {
    Navigator.pushNamed(context, Loginscreen.routename);
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Scaffold(
      body: SafeArea(
          child: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: size.width / 9,
            ),
            Center(
              child: Text(
                "Welcome to Whatsapp",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: size.width / 12,
                ),
              ),
            ),
            SizedBox(
              height: size.width / 9,
            ),
            Image.asset(
              'assets/bg.png',
              width: size.width * 0.6, //size.width / 0.01,
              height: size.height / 2.1,
              //fit: BoxFit.fitWidth,
              color: tabColor,
            ),
            SizedBox(
              height: size.width / 9,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: size.width / 72),
              child: Text(
                textAlign: TextAlign.center,
                'Read our Privacy Policy.Tab "Agree and continue" to accept the Terms of Service.',
                style:
                    TextStyle(fontSize: size.width * 0.040, color: Colors.grey),
              ),
            ),
            SizedBox(
              height: size.width / 9,
            ),
            LayoutBuilder(
              builder: (context, Constraints) => Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: size.width * 0.11, vertical: 20),
                child: SizedBox(
                    width: double.infinity,
                    height: Constraints.maxWidth > 900
                        ? size.width / 10
                        : size.width / 12,
                    child: CustomButton(
                        text: "AGREE AND CONTINUE",
                        fontsize: size.width * 0.040,
                        onPressed: () => navigatetoLoginscreen(context))),
              ),
            ),
          ],
        ),
      )),
    );
  }
}
