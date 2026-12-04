import 'package:material_ui/material_ui.dart';

import '../../../core/route/approute.dart';
import '../../../core/route/const_route.dart';
import '../../../core/utils/style.dart';
import '../../../core/widget/custom_text_form_field.dart';
import '../../../core/widget/custombutton.dart';
import '../../../core/widget/mediumtitle.dart';
import '../../../core/widget/subtitle_widget.dart';
import '../../../core/widget/title_widet.dart';

class Loginpage extends StatefulWidget {
  const Loginpage({super.key});

  @override
  State<Loginpage> createState() => _LoginpageState();
}

class _LoginpageState extends State<Loginpage> {
  GlobalKey<FormState> formState = GlobalKey();
  bool obscuretext = true;
  TextEditingController emailControlle = TextEditingController();
  TextEditingController passWordControlle = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Form(
          key: formState,
          child: Padding(
            padding: EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TitleWidet(title: "Login to your account"),
                SizedBox(height: 8),
                SubtitleWidget(subtitle: "It’s great to see you again."),
                SizedBox(height: 24),
                Mediumtitle(mediumTitle: "User Name"),
                SizedBox(height: 4),
                CustomTextFormField(
                  hint: "Enter your email address",
                  textEditingController: emailControlle,
                  //  validator: (value) {
                  //    if (value!.isEmpty) {
                  //      return "This is Field is Requried";
                  //    } else if (!value.endsWith("@gmail.com")) {
                  //      return "Field Must be End With @gmail.com";
                  //    }
                  //    return null;
                  //  },
                ),
                SizedBox(height: 16),
                Mediumtitle(mediumTitle: "PassWord"),
                SizedBox(height: 4),
                CustomTextFormField(
                  textEditingController: passWordControlle,
                  //  validator: (value) {
                  //    if (value!.isEmpty) {
                  //      return "This is Field is Required";
                  //    } else if (value.length < 8) {
                  //      return "PassWord Must be greater than 8";
                  //    }
                  //    return null;
                  //  },
                  obscuretext: obscuretext,
                  hint: "Enter your PassWord",
                  icon: IconButton(
                    onPressed: () {
                      setState(() {
                        obscuretext = !obscuretext;
                      });
                    },
                    icon: obscuretext
                        ? Icon(Icons.visibility_off)
                        : Icon(Icons.visibility),
                  ),
                ),
                SizedBox(height: 70),
                Custombutton(
                  buttonName: "Sign in",
                  onPressed: () async {
                    if (formState.currentState!.validate()) {}
                  },
                ),
                Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Don't have an account? ", style: AppStyle.subtitle),
                    GestureDetector(
                      onTap: () {
                        goRouter.goNamed(RouteName.registerName);
                      },
                      child: Mediumtitle(mediumTitle: "Register"),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
