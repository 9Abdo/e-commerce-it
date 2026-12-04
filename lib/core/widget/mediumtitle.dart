

import 'package:material_ui/material_ui.dart';

import '../utils/style.dart';

class Mediumtitle extends StatelessWidget {
  const Mediumtitle({super.key, required this.mediumTitle});
  final String mediumTitle;

  @override
  Widget build(BuildContext context) {
    return Text(mediumTitle, style: AppStyle.mediumStyle);
  }
}
