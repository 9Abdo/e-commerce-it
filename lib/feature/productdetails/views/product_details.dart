import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/utils/style.dart';
import '../../../core/widget/custombutton.dart';
import '../../home/model/productmodel.dart';

class ProductDetails extends StatefulWidget {
  const ProductDetails({super.key, required this.productmodel});
  final Productmodel productmodel;

  @override
  State<ProductDetails> createState() => _ProductDetailsState();
}

class _ProductDetailsState extends State<ProductDetails>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;
  late Animation<double> fade;
  late Animation<Offset> slide;

  @override
  void initState() {
    controller = AnimationController(
      duration: Duration(seconds: 1),
      vsync: this,
    );
    fade = CurvedAnimation(parent: controller, curve: Curves.easeIn);
    slide = Tween<Offset>(
      begin: Offset(0, 0.3),
      end: Offset.zero,
    ).animate(controller);
    controller.forward();
    super.initState();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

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
                  tag: widget.productmodel.id,
                  child: CachedNetworkImage(
                    width: double.infinity,
                    imageUrl: widget.productmodel.image,
                    fadeInDuration: Duration.zero,
                    fadeOutDuration: Duration.zero,
                    placeholder: (context, url) => CachedNetworkImage(
                      imageUrl: url,
                      memCacheWidth: 200,
                      memCacheHeight: 200,
                      fit: BoxFit.cover,
                    ),
                    errorWidget: (context, url, error) => Icon(Icons.error),
                  ),
                ),
                SizedBox(height: 12),
                FadeTransition(
                  opacity: fade,
                  child: SlideTransition(
                    position: slide,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.productmodel.clothesType,
                          style: AppStyle.appBarStyle,
                        ),
                        SizedBox(height: 13),
                        Row(
                          children: [
                            Icon(Icons.star, color: Colors.orangeAccent),
                            Text(" 4.0/5", style: AppStyle.mediumStyle),
                          ],
                        ),
                        Text(
                          widget.productmodel.description,
                          style: AppStyle.subtitle,
                        ),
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
                                  "${widget.productmodel.price}",
                                  style: AppStyle.appBarStyle,
                                ),
                              ],
                            ),
                            SizedBox(width: 8),
                            Expanded(
                              child: Custombutton(
                                buttonName: "Added to Cart",
                                onPressed: () {},
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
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
