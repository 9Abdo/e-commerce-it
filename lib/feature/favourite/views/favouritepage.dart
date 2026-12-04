import 'package:ecommerceit/core/utils/style.dart';
import 'package:material_ui/material_ui.dart';

import '../widget/grid_view_favourite.dart';

class FavoritePage extends StatelessWidget {
  const FavoritePage({super.key, required this.scaffoldKey});
  final GlobalKey<ScaffoldState> scaffoldKey;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Favourite", style: AppStyle.appBarStyle),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            scaffoldKey.currentState?.openDrawer();
          },
          icon: Icon(Icons.menu),
        ),
      ),
      body: Padding(padding: EdgeInsets.all(16), child: GridViewFavourite()),
    );
  }
}
