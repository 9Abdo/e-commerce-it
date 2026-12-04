import 'package:material_ui/material_ui.dart';

import '../../../core/utils/style.dart';
import 'count_button.dart';

class CartItem extends StatelessWidget {
  final int count;
  final VoidCallback onAdd;
  final VoidCallback onRemove;
  final String image;
  final String name;
  final double price;
  final VoidCallback onDelete;

  const CartItem({
    super.key,
    required this.count,
    required this.onAdd,
    required this.onRemove,
    required this.image,
    required this.name,
    required this.price,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              image: DecorationImage(
                image: AssetImage(image),
                fit: BoxFit.cover,
              ),
            ),
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: AppStyle.titlecard,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  "\$$price",
                  style: AppStyle.titlecard.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
          Column(
            children: [
              IconButton(
                onPressed: onDelete,
                icon: Icon(Icons.delete, color: Colors.red),
              ),
              Padding(
                padding: EdgeInsets.all(12),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CountButton(icon: Icons.remove, onTap: onRemove),
                    SizedBox(width: 8),
                    Text("$count"),
                    SizedBox(width: 8),
                    CountButton(icon: Icons.add, onTap: onAdd),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
