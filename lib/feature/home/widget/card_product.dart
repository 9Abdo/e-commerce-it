import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerceit/feature/home/model/productmodel.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/route/approute.dart';
import '../../../core/route/const_route.dart';
import '../../../core/utils/style.dart';

class CardProduct extends StatefulWidget {
  const CardProduct({super.key, required this.productmodel});
  final Productmodel productmodel;

  @override
  State<CardProduct> createState() => _CardProductState();
}

class _CardProductState extends State<CardProduct> {
  bool isFavorite = false;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        goRouter.pushNamed(
          RouteName.productdetailsName,
          extra: widget.productmodel,
        );
      },
      child: Container(
        color: Colors.white,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Hero(
                tag: widget.productmodel.id,
                child: CachedNetworkImage(
                  width: 161,
                  height: 174,
                  fit: BoxFit.cover,
                  imageUrl: widget.productmodel.image,
                  memCacheHeight: 200,
                  memCacheWidth: 200,
                  placeholder: (context, url) =>
                      Container(color: Colors.grey[300]),
                  errorWidget: (context, url, error) =>
                      Icon(Icons.broken_image, size: 40),
                ),
              ),
            ),
            SizedBox(height: 8),
            Text(
              widget.productmodel.clothesType.length > 12
                  ? widget.productmodel.clothesType.substring(0, 12)
                  : widget.productmodel.clothesType,
              style: AppStyle.mediumStyle,
            ),
            Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  r'$'
                  "${widget.productmodel.price}",
                  style: AppStyle.pricesubtitle,
                ),
                IconButton(
                  onPressed: () {
                    setState(() {
                      isFavorite = !isFavorite;
                    });
                  },
                  icon: Icon(
                    isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: Colors.red,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
