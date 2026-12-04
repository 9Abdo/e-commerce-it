import '../model/productmodel.dart';

import 'package:material_ui/material_ui.dart';

import 'card_product.dart';

class Grideviewcard extends StatelessWidget {
  const Grideviewcard({super.key, required this.productmodel});
  final List<Productmodel> productmodel;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: productmodel.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: .63,
        crossAxisSpacing: 20,
        mainAxisSpacing: 15,
      ),
      itemBuilder: (context, index) {
        return CardProduct(productmodel: productmodel[index]);
      },
    );
  }
}
