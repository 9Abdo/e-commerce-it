import 'package:dio/dio.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widget/custom_text_form_field.dart';
import '../../../core/widget/title_widet.dart';
import '../model/productmodel.dart';
import '../services/product_services.dart';
import '../widget/containericon.dart';
import '../widget/futurebuilder.dart';
import '../widget/slider_view.dart';

class HomePageView extends StatefulWidget {
  const HomePageView({super.key, required this.scaffoldKey});
  final GlobalKey<ScaffoldState> scaffoldKey;

  @override
  State<HomePageView> createState() => _MainhomeState();
}

class _MainhomeState extends State<HomePageView> {
  TextEditingController search = TextEditingController();
  late Future<List<Productmodel>> clothesFuture;
  @override
  void initState() {
    super.initState();
    clothesFuture = ProductServices(Dio()).getProduct();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: TitleWidet(title: "Discover"),
          leading: IconButton(
            onPressed: () {
              widget.scaffoldKey.currentState?.openDrawer();
            },
            icon: Icon(Icons.menu),
          ),
        ),
        body: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: CustomTextFormField(
                      hint: "Search for Clothes...",
                      textEditingController: search,

                      prefxicon: IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.search),
                      ),
                    ),
                  ),
                  SizedBox(width: 8),
                  Containericon(),
                ],
              ),
              SizedBox(height: 24),
              Expanded(
                child: Column(
                  children: [
                    SliderView(),
                    SizedBox(height: 16),
                    Expanded(child: Futurebuilder(future: clothesFuture)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
