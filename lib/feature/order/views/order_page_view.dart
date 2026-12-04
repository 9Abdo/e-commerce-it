
import 'package:ecommerceit/feature/order/views/complete_page_view.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/utils/color.dart';
import '../../../core/utils/style.dart';
import 'pending_page_view.dart';

class OrderPageView extends StatelessWidget {
  const OrderPageView({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text("Orders", style: AppStyle.titleStyle),
          centerTitle: true,
          bottom: TabBar(
            indicatorColor: Colors.orange,
            indicatorWeight: 5,
            labelColor: AppColor.primaryColor,
            labelStyle: AppStyle.pricesubtitle,
            tabs: [
              Tab(text: "Pending"),
              Tab(text: "Completed"),
            ],
          ),
        ),
        body: TabBarView(children: [PendingPageView(), CompletedPageView()]),
      ),
    );
  }
}
