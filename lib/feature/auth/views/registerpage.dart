import 'package:ecommerceit/core/utils/snackbar.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/route/approute.dart';
import '../../../core/route/const_route.dart';
import '../../../core/utils/style.dart';
import '../../../core/widget/custom_text_form_field.dart';
import '../../../core/widget/custombutton.dart';
import '../../../core/widget/mediumtitle.dart';
import '../../../core/widget/subtitle_widget.dart';
import '../../../core/widget/title_widet.dart';

class Registerpage extends StatefulWidget {
  const Registerpage({super.key});

  @override
  State<Registerpage> createState() => _RegisterpageState();
}

class _RegisterpageState extends State<Registerpage> {
  GlobalKey<FormState> formState = GlobalKey();
  bool obscuretext1 = true;
  bool obscuretext2 = true;
  bool isLoading = false;
  TextEditingController fullNameControlle = TextEditingController();
  TextEditingController emailControlle = TextEditingController();
  TextEditingController passwordControlle = TextEditingController();
  TextEditingController confirmPasswordControlle = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Form(
          key: formState,
          child: Padding(
            padding: EdgeInsets.all(24),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TitleWidet(title: "Create an account"),
                  SizedBox(height: 8),
                  SubtitleWidget(subtitle: "Let’s create your account."),
                  SizedBox(height: 24),
                  Mediumtitle(mediumTitle: "Full Name"),
                  SizedBox(height: 4),
                  CustomTextFormField(
                    //   validator: (value) {
                    //     if (value!.isEmpty) {
                    //       return "This is Field is Required";
                    //     }
                    //     return null;
                    //   },
                    hint: "Enter your full name",
                    textEditingController: fullNameControlle,
                  ),
                  SizedBox(height: 16),
                  Mediumtitle(mediumTitle: "User Name"),
                  SizedBox(height: 4),
                  CustomTextFormField(
                    //validator: (value) {
                    //  if (value!.isEmpty) {
                    //    return "This is Field is Required";
                    //  } else if (!value.endsWith("@gmail.com")) {
                    //    return "Field Must be End With @gmail.com";
                    //  }
                    //  return null;
                    //},
                    hint: "Enter your email address",
                    textEditingController: emailControlle,
                  ),
                  SizedBox(height: 16),
                  Mediumtitle(mediumTitle: "PassWord"),
                  SizedBox(height: 4),
                  CustomTextFormField(
                    // validator: (value) {
                    //   if (value!.isEmpty) {
                    //     return "This is Field is Requried";
                    //   } else if (value.length < 8) {
                    //     return "PassWord Must be greater than 8";
                    //   }
                    //   return null;
                    // },
                    obscuretext: obscuretext1,
                    hint: "Enter your PassWord",
                    textEditingController: passwordControlle,
                    icon: IconButton(
                      onPressed: () {
                        setState(() {
                          obscuretext1 = !obscuretext1;
                        });
                      },
                      icon: obscuretext1
                          ? Icon(Icons.visibility_off)
                          : Icon(Icons.visibility),
                    ),
                  ),
                  SizedBox(height: 16),
                  Mediumtitle(mediumTitle: "Confirm PassWord"),
                  SizedBox(height: 4),
                  CustomTextFormField(
                    //validator: (value) {
                    //  if (value!.isEmpty) {
                    //    return "This is Field is Required";
                    //  } else if (value.length < 8) {
                    //    return "PassWord Must be greater than 8";
                    //  } else if (value != passwordControlle.text) {
                    //    return "Confirm PassWord Must be Matchin PassWord";
                    //  }
                    //  return null;
                    //},
                    obscuretext: obscuretext2,
                    textEditingController: confirmPasswordControlle,
                    hint: "Enter your PassWord",
                    icon: IconButton(
                      onPressed: () {
                        setState(() {
                          obscuretext2 = !obscuretext2;
                        });
                      },
                      icon: obscuretext2
                          ? Icon(Icons.visibility_off)
                          : Icon(Icons.visibility),
                    ),
                  ),
                  SizedBox(height: 70),
                  Custombutton(
                    buttonName: "Register",
                    isLoading: isLoading,
                    onPressed: ()async {
                      setState(() {
                        isLoading = true;
                      });
                    await Future.delayed(Duration(seconds: 2));
                      setState(() {
                        isLoading = false;
                      });
                      showSnackBar(
                        context,
                        snack: "Register Successful",
                        color: Colors.green,
                      );
                      context.pushReplacementNamed(
                        RouteName.mainHomeName,
                        extra: [fullNameControlle.text, emailControlle.text],
                      );
                    },
                  ),
                  SizedBox(height: 60),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Already have an account? ",
                        style: AppStyle.subtitle,
                      ),
                      GestureDetector(
                        onTap: () {
                          goRouter.goNamed(RouteName.loginName);
                        },
                        child: Mediumtitle(mediumTitle: "login"),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
