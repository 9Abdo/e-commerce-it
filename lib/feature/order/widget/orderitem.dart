

import 'package:material_ui/material_ui.dart';

import '../../../core/utils/color.dart';
import '../../../core/utils/style.dart';

class OrderItem extends StatelessWidget {
  const OrderItem({
    super.key,
    required this.id,
    required this.status,
    required this.date,
    required this.price,
    this.onTap,
  });

  final String id;
  final String status;
  final String date;
  final double price;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 8),
      child: GestureDetector(
        onTap: onTap,
        child: Card(
          child: Padding(
            padding: EdgeInsets.all(10),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundColor: AppColor.primaryColor,
                  child: const Icon(Icons.shopping_basket, color: Colors.white),
                ),

                SizedBox(width: 12),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "Order #$id",
                        style: AppStyle.titlecard,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),

                      SizedBox(height: 4),

                      Text(
                        status,
                        style: TextStyle(
                          color: status == "Delivered"
                              ? Colors.greenAccent
                              : AppColor.redColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      SizedBox(height: 4),

                      Text(
                        date,
                        style: const TextStyle(color: AppColor.grayColor),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),

                SizedBox(width: 32),

                Flexible(
                  child: Column(
                    children: [
                      IconButton(
                        onPressed: () async {
                          
                        },
                        icon: Icon(
                          Icons.delete_outlined,
                          color: AppColor.redColor,
                        ),
                      ),
                      Text(
                        "${price.toStringAsFixed(2)} \$",
                        style: AppStyle.pricesubtitle.copyWith(fontSize: 18),
                        textAlign: TextAlign.end,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
