import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:task_project_design/Screens/nextScreen.dart';
import 'package:task_project_design/utils/asset_path.dart';
import 'package:task_project_design/utils/text_style.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    _nextScreen();
    super.initState();
  }

  Future<void> _nextScreen() async{
   await Future.delayed(Duration(seconds: 3));
    Navigator.pushAndRemoveUntil(
        context, MaterialPageRoute(builder: (context) => NextScreen(),), (
        e) => false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _splashScreenDesign(context),
    );
  }

  Widget _splashScreenDesign(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Center(
        child: Column(
          children: [
            Expanded(
              child: Column(
                children: [
                  SizedBox(
                    height: 120,
                  ),
                  SvgPicture.asset(AssetsPath.splashScreenImages,height: 200,width: 200,),
                  SizedBox(
                    height: 20,
                  ),
                  Text(
                    'Theory test in my Language',
                    style: Theme.of(
                      context,
                    ).textTheme.headlineMedium!.copyWith(fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: 15,),
                  Text(
                    "I must write the real test will be in English language and this app just helps you to understand the material in your language",
                    textAlign: TextAlign.center,
                    style: AllTextStyles.simpleText())
                ],
              ),
            ),
            CircularProgressIndicator(),
            SizedBox(height: 120,)
          ],
        ),
      ),
    );
  }
}
