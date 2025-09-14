import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:whatsapp_clone_responsive/features/auth/controller/authController.dart';

class Otpscreen extends ConsumerWidget {
  final String verificationid;
  static const String routename = '/otp-screen';
  Otpscreen({super.key, required this.verificationid});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    void verifyOTP({required String otp, required verificationid}) {
      ref.read(authcontrollerProvider).verifyOTP(
          context: context, otp: otp, verificationid: verificationid);
    }

    final size = MediaQuery.of(context).size;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(
                  height: 20, //size.height / 0.9,
                ),
                const Text(
                  'Verify your number',
                  style: TextStyle(fontSize: 25, color: Colors.white),
                ),
                const SizedBox(
                  height: 20, //size.height / 0.9,
                ),
                const Text(
                  'We have sent a sms with a code ',
                  style: TextStyle(fontSize: 20, color: Colors.white),
                ),
                const SizedBox(
                  height: 20,
                ),
                SizedBox(
                  width: size.width * 0.5,
                  child: TextFormField(
                    keyboardType: TextInputType.number,
                    textAlign: TextAlign.center,
                    onChanged: (val) {
                      if (val.length == 6) {
                        print('inside body meant 6');
                        verifyOTP(
                            otp: val.trim(), verificationid: verificationid);
                      }
                      print('outside body meant less than 6');
                    },
                    decoration: const InputDecoration(
                      hintText: '- - - - - - ',
                      hintStyle: TextStyle(fontSize: 30, color: Colors.white),
                    ),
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
