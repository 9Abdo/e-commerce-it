
import 'package:material_ui/material_ui.dart';

import '../utils/style.dart';

class SubtitleWidget extends StatelessWidget {
  const SubtitleWidget({super.key, required this.subtitle});
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Text(subtitle, style: AppStyle.subtitle);
  }
}
