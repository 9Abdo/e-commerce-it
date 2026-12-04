import 'package:material_ui/material_ui.dart';

import '../../../core/utils/constimage.dart';
import '../../../core/utils/style.dart';

class GridViewFavourite extends StatelessWidget {
  const GridViewFavourite({super.key});

  @override
  Widget build(BuildContext context) {
    List productmodel = [
      {"image": Constimage.cartClothImage, "name": "Clothes", "price": 200.0},
      {"image": Constimage.cartShoesImage, "name": "Shoes", "price": 200.0},
      {"image": Constimage.cartShoesImage, "name": "Shoes", "price": 200.0},
      {"image": Constimage.cartClothImage, "name": "Clothes", "price": 200.0},
    ];
    return GridView.builder(
      itemCount: productmodel.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: .7,
        crossAxisSpacing: 20,
        mainAxisSpacing: 8,
      ),
      itemBuilder: (context, index) {
        return GestureDetector(
          onTap: () {},
          child: Container(
            color: Colors.white,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset(
                    productmodel[index]["image"],
                    width: double.infinity,
                    height: 160,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(height: 8),
                Text(productmodel[index]["name"], style: AppStyle.mediumStyle),
                Spacer(),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      r'$'
                      "${productmodel[index]["price"]}",
                      style: AppStyle.pricesubtitle,
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: Icon(Icons.favorite, color: Colors.red),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
