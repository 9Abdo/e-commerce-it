import 'package:material_ui/material_ui.dart';

import '../widget/orderitem.dart';

class CompletedPageView extends StatelessWidget {
  const CompletedPageView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.only(top: 10),
      itemCount: 5,
      itemBuilder: (context, index) {
        return OrderItem(
          id: "5",
          status: "Delivered",
          date: "12 Aug 2026",
          price: 205,
          onTap: () {},
        );
      },
    );
  }
}
