import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:task_project_design/Screens/get_started_screen.dart';
import 'package:task_project_design/utils/asset_path.dart';
import 'package:task_project_design/utils/text_style.dart';

class NextScreen extends StatefulWidget {
  const NextScreen({super.key});

  @override
  State<NextScreen> createState() => _NextScreenState();
}

class _NextScreenState extends State<NextScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: Column(
            children: [
              Expanded(
                child: Column(
                  children: [
                    SizedBox(height: 70,),
                    SvgPicture.asset(AssetsPath.nextScreenImages,height: 350,width: 250,),
                    SizedBox(height: 30,),
                    Text('Best online courses in the world', style: Theme.of(context,)
                        .textTheme
                        .headlineMedium!
                        .copyWith(fontWeight: FontWeight.w600),
                      textAlign: TextAlign.center,),
                    Text(
                      'Now you can learn anywhere,anytime,even if there in no internet access',
                      style: AllTextStyles.simpleText(),
                      textAlign: TextAlign.center,),
                  ],
                ),
              ),
              ElevatedButton(onPressed: _onTapNextButton, child: Text('Next')),
              SizedBox(
                height: 40,
              )
            ],
          ),
        ),
      ),
    );
  }
  void _onTapNextButton(){
    Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => GetStartedScreen()), (p) => false);
  }
}
