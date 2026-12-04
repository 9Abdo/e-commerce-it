
import 'package:material_ui/material_ui.dart';

import '../utils/style.dart';

class TitleWidet extends StatelessWidget {
  const TitleWidet({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(title, style: AppStyle.titleStyle);
  }
}
