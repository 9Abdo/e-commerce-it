
import 'package:material_ui/material_ui.dart';

import '../../../core/utils/style.dart';

class RowPrice extends StatelessWidget {
  const RowPrice({
    super.key,
    required this.title,
    required this.value,
    this.isTotal = false,
  });
  final String title;
  final bool isTotal;
  final double value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: isTotal ? AppStyle.mediumStyle : AppStyle.pricesubtitle,
          ),
          Text("\$ ${value.toStringAsFixed(2)}", style: AppStyle.mediumStyle),
        ],
      ),
    );
  }
}
