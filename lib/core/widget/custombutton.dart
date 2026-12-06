import 'package:material_ui/material_ui.dart';

import '../utils/color.dart';
import '../utils/style.dart';

class Custombutton extends StatelessWidget {
  const Custombutton({
    super.key,
    required this.buttonName,
    required this.onPressed,
    this.isLoading = false,
  });
  final String buttonName;
  final void Function()? onPressed;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: isLoading ? AppColor.grayColor : AppColor.primaryColor,
        minimumSize: Size(double.infinity, 50),
      ),
      onPressed: onPressed,
      child: isLoading
          ? Center(child: CircularProgressIndicator(color: Colors.white))
          : Text(buttonName, style: AppStyle.buttonStyle),
    );
  }
}
