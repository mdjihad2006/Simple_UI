import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:task_project_design/utils/asset_path.dart';
import 'package:task_project_design/utils/text_style.dart';

class GetStartedScreen extends StatefulWidget {
  const GetStartedScreen({super.key});

  @override
  State<GetStartedScreen> createState() => _GetStartedScreenState();
}

class _GetStartedScreenState extends State<GetStartedScreen> {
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
                    SvgPicture.asset(AssetsPath.getStartedScreenImages,height: 250,),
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
              ElevatedButton(onPressed: (){

              }, child: Text('Get Started')),
              SizedBox(
                height: 40,
              )
            ],
          ),
        ),
      ),
    );
  }
}
