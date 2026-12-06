


import 'package:material_ui/material_ui.dart';

import '../utils/color.dart';
import '../utils/style.dart';

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({
    super.key,
    required this.hint,
    this.icon,
    this.obscuretext = false,
    this.validator,
    required this.textEditingController, this.prefxicon, 
  });
  final String hint;
  final IconButton? icon;
  final bool obscuretext;
  final String? Function(String?)? validator;
  final TextEditingController textEditingController;
  final IconButton? prefxicon;


  @override
  Widget build(BuildContext context) {
    return TextFormField(
      
      
      validator: validator,
      obscureText: obscuretext,
      controller: textEditingController,
      
      cursorColor: AppColor.grayColor,
      decoration: InputDecoration(
        
        hint: Text(hint, style: AppStyle.subtitle),
        suffixIcon: icon,
        prefixIcon:prefxicon ,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.grey, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.grey, width: 1),
        ),
      ),
    );
  }
}
