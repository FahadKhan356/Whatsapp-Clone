import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:whatsapp_clone_responsive/commons/utils/customButton.dart';
import 'package:country_picker/country_picker.dart';
import 'package:whatsapp_clone_responsive/commons/utils/showSnackbar.dart';
import 'package:whatsapp_clone_responsive/features/auth/controller/authController.dart';

class Loginscreen extends ConsumerStatefulWidget {
  static const routename = '/login-screen';
  const Loginscreen({super.key});

  @override
  ConsumerState<Loginscreen> createState() => _LoginscreenState();
}

Country? country;

class _LoginscreenState extends ConsumerState<Loginscreen> {
  final phoneNumberController = TextEditingController();
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    phoneNumberController.dispose();
  }

  void pickCountry() {
    showCountryPicker(
        countryListTheme: const CountryListThemeData(
            searchTextStyle: TextStyle(color: Colors.white),
            inputDecoration: InputDecoration(
              labelStyle: TextStyle(color: Colors.white),
              label: Text('Search country'),
              focusedBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: Colors.white),
              ),
              enabledBorder: UnderlineInputBorder(
                borderSide:
                    BorderSide(color: Colors.white), // Change color here
              ),
            ),
            backgroundColor: Colors.black,
            textStyle: TextStyle(color: Colors.white)),
        context: context,
        onSelect: (Country _country) {
          setState(() {
            country = _country;
            //print(" hello c=${country!.phoneCode}");
          });
        });
  }

  @override
  Widget build(BuildContext context) {
    void sendPhonenumber() {
      try {
        final phonenumber = phoneNumberController.text.trim();
        if (country != null && phonenumber.isNotEmpty) {
          ref
              .read(authcontrollerProvider)
              .signinPhone('+${country!.phoneCode}$phonenumber', context);
        } else {
          showsnackbar(context: context, content: 'some fields are unfilled');
        }
      } catch (e) {
        showsnackbar(context: context, content: e.toString());
      }
    }

    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios,
            color: Colors.white,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        title: const Text(
          'Enter your phone number',
          style: TextStyle(fontSize: 28, color: Colors.white),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                height: size.height * 0.04,
              ),
              Text(
                textAlign: TextAlign.center,
                'Whatsapp we need to verify your phone number',
                style: TextStyle(fontSize: 23, color: Colors.white),
              ),
              SizedBox(
                height: size.height * 0.02,
              ),
              TextButton(
                  onPressed: pickCountry,
                  child: const Text(
                    'Pick Country',
                    style: TextStyle(fontSize: 22, color: Colors.blue),
                  )),
              SizedBox(
                height: size.height * 0.05,
              ),
              Row(
                children: [
                  if (country != null)
                    Text(
                      '+${country!.phoneCode}',
                      style: const TextStyle(color: Colors.white, fontSize: 20),
                    ),
                  SizedBox(width: size.width * 0.013),
                  Expanded(
                    child: TextFormField(
                      controller: phoneNumberController,
                      style: const TextStyle(color: Colors.white, fontSize: 20),
                      decoration: const InputDecoration(
                        enabledBorder: UnderlineInputBorder(
                            borderSide: BorderSide(color: Colors.grey)),
                        focusedBorder: UnderlineInputBorder(
                            borderSide: BorderSide(color: Colors.grey)),
                        hintText: 'phone number',
                        hintStyle: TextStyle(color: Colors.grey, fontSize: 21),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: size.height / 2.3,
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: SizedBox(
                  width: 160,
                  height: 60,
                  child: CustomButton(text: 'NEXT', onPressed: sendPhonenumber),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
