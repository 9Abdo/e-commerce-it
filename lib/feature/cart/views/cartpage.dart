import 'package:ecommerceit/core/utils/constimage.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/utils/style.dart';
import '../../../core/widget/custombutton.dart';
import '../widget/card_item.dart';
import '../widget/row_price.dart';

class Cartpage extends StatefulWidget {
  const Cartpage({super.key, required this.scaffoldKey});
  final GlobalKey<ScaffoldState> scaffoldKey;

  @override
  State<Cartpage> createState() => _CartpageState();
}

class _CartpageState extends State<Cartpage> {
  List cartItems = [
    {
      "image": Constimage.cartClothImage,
      "name": "Clothes",
      "price": 150.0,
      "count": 1,
    },
    {
      "image": Constimage.cartShoesImage,
      "name": "Shoes",
      "price": 200.0,
      "count": 1,
    },
  ];
  int countProduct = 1;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text("My Cart", style: AppStyle.appBarStyle),
          centerTitle: true,
          leading: IconButton(
            onPressed: () {
              widget.scaffoldKey.currentState?.openDrawer();
            },
            icon: Icon(Icons.menu),
          ),
        ),
        body: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: cartItems.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: EdgeInsets.all(8.0),
                      child: CartItem(
                        count: cartItems[index]["count"],
                        onAdd: () {
                          setState(() {
                            cartItems[index]["count"]++;
                          });
                        },
                        onRemove: () {
                          setState(() {
                            cartItems[index]["count"] =
                                cartItems[index]["count"] > 1
                                ? cartItems[index]["count"] - 1
                                : 1;
                          });
                        },
                        onDelete: () {},
                        image: cartItems[index]["image"],
                        name: cartItems[index]["name"],
                        price: cartItems[index]["price"],
                      ),
                    );
                  },
                ),
              ),
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                  boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
                ),
                child: Column(
                  children: [
                    RowPrice(
                      title: "Sub-total",
                      value:
                          cartItems[0]["price"] * cartItems[0]["count"] +
                          cartItems[1]["price"] * cartItems[1]["count"],
                    ),
                    RowPrice(title: "VAT (0%)", value: 10),
                    RowPrice(title: "Shipping fee", value: 20),
                    Divider(),
                    RowPrice(
                      title: "Total",
                      value:
                          cartItems[0]["price"] * cartItems[0]["count"] +
                          cartItems[1]["price"] * cartItems[1]["count"] +
                          10 +
                          20,
                      isTotal: true,
                    ),
                  ],
                ),
              ),
              SizedBox(height: 16),
              Custombutton(
                buttonName: "Go To Checkout",
                onPressed: () async {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}
