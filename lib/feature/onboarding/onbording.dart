
import 'package:material_ui/material_ui.dart';

import '../../core/route/approute.dart';
import '../../core/route/const_route.dart';
import '../../core/utils/constimage.dart';
import '../../core/utils/style.dart';
import '../../core/widget/custombutton.dart';

class Onbording extends StatelessWidget {
  const Onbording({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: EdgeInsets.all(24),
          child: ListView(
            children: [
              SizedBox(height: 120),
              Center(
                child: Container(
                  width: 150,
                  height: 150,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    image: DecorationImage(
                      image: AssetImage(Constimage.onbordingimage),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 8),
              Center(child: Text("Welcome", style: AppStyle.titleStyle)),
              SizedBox(height: 8),
              Center(
                child: Text(
                  "Discover the latest fashion trends and shop your favourite clothes easily",
                  style: AppStyle.subtitle,
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(height: 100),
              Custombutton(
                buttonName: "Login",
                onPressed: () {
                  goRouter.pushReplacementNamed(RouteName.loginName);
                },
              ),
              SizedBox(height: 16),
              Custombutton(
                buttonName: "signup",
                onPressed: () {
                  goRouter.pushReplacementNamed(RouteName.registerName);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
