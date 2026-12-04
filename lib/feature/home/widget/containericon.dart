
import 'package:material_ui/material_ui.dart';

import '../../../core/utils/color.dart';

class Containericon extends StatelessWidget {
  const Containericon({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: AppColor.primaryColor,
                  ),
                  child: Center(
                    child: Icon(
                      Icons.filter_alt,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                );
  }
}