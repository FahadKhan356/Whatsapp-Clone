import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:whatsapp_clone_responsive/Routes.dart';
import 'package:whatsapp_clone_responsive/features/auth/controller/authController.dart';
import 'package:whatsapp_clone_responsive/features/landing/screens/Landing.dart';
import 'package:whatsapp_clone_responsive/firebase_options.dart';
import 'package:whatsapp_clone_responsive/widgets/colors_.dart';
import 'package:whatsapp_clone_responsive/features/chat/screen/mobile_screen_layout.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await FirebaseAppCheck.instance.activate(
    androidProvider: AndroidProvider.debug,
  );
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: ThemeData().copyWith(
            brightness: Brightness.dark,
            scaffoldBackgroundColor: backgroundColor,
            appBarTheme: const AppBarTheme(backgroundColor: backgroundColor)),
        onGenerateRoute: (settings) => generatRoute(settings),
        home: ref.watch(userauthdataProvider).when(data: (user) {
          if (user != null) {
            return const Mobilescreenlayout();
          }
          return const Landing_screen();
        }, error: (user, trace) {
          return Text(user.toString());
        }, loading: () {
          return const Center(
            child: CircularProgressIndicator(),
          );
        })
        // //Landing_screen(),

        //Userinformation(),
        //Otpscreen(verificationid: 'sdsd' ?? ''),
        //Landing_screen(),
        //const ResponsiveLayout(
        //   mobileScreenLayout: Mobilescreenlayout(),
        //   webScreenLayout: Webscreenlayout()),
        );
  }
}
