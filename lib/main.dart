import 'package:flutter/cupertino.dart';
import 'constants.dart';
import 'screens/login_screen.dart';

void main() => runApp(const EduApp());

class EduApp extends StatelessWidget {
  const EduApp({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoApp(
      title: 'EduApp',
      debugShowCheckedModeBanner: false,
      theme: const CupertinoThemeData(
        brightness: Brightness.dark,
        primaryColor: kAccent,
        scaffoldBackgroundColor: kBg,
        barBackgroundColor: kCard,
        textTheme: CupertinoTextThemeData(
          primaryColor: kAccent,
          textStyle: TextStyle(
            color: CupertinoColors.white,
            fontFamily: '.SF Pro Text',
          ),
          navTitleTextStyle: TextStyle(
            color: CupertinoColors.white,
            fontSize: 17,
            fontWeight: FontWeight.w600,
          ),
          navLargeTitleTextStyle: TextStyle(
            color: CupertinoColors.white,
            fontSize: 34,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      home: const LoginScreen(),
    );
  }
}
