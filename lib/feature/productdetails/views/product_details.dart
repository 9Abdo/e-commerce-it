import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/utils/style.dart';
import '../../../core/widget/custombutton.dart';
import '../../home/model/productmodel.dart';

class ProductDetails extends StatelessWidget {
  const ProductDetails({super.key, required this.productmodel});
  final Productmodel productmodel;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text("Details", style: AppStyle.appBarStyle),
          centerTitle: true,
        ),
        body: Padding(
          padding: EdgeInsets.all(24),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Hero(
                  tag: productmodel.id,
                  child: CachedNetworkImage(
                    imageUrl: productmodel.image,
                    progressIndicatorBuilder: (context, url, downloadProgress) =>
                      Center(
                          child: CircularProgressIndicator(
                            value: downloadProgress.progress,
                          ),
                        ),
                    errorWidget: (context, url, error) => Icon(Icons.error),
                  ),
                ),
                SizedBox(height: 12),
                Text(productmodel.clothesType, style: AppStyle.appBarStyle),
                SizedBox(height: 13),
                Row(
                  children: [
                    Icon(Icons.star, color: Colors.orangeAccent),
                    Text(" 4.0/5", style: AppStyle.mediumStyle),
                  ],
                ),
                Text(productmodel.description, style: AppStyle.subtitle),
                SizedBox(height: 16),
                SizedBox(width: double.infinity, child: Divider()),
                SizedBox(height: 15),
                Row(
                  children: [
                    Column(
                      children: [
                        Text("Price", style: AppStyle.subtitle),
                        Text(
                          r'$'
                          "${productmodel.price}",
                          style: AppStyle.appBarStyle,
                        ),
                      ],
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: Custombutton(
                        buttonName: "Added to Cart" ,
                        onPressed: () {},
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
