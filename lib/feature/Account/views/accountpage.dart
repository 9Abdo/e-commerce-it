import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/route/const_route.dart';
import '../../../core/utils/style.dart';
import '../widgets/add_phote.dart';
import '../widgets/list_tile.dart';

class Accountpage extends StatelessWidget {
  const Accountpage({super.key, required this.scaffoldKey});
  final GlobalKey<ScaffoldState> scaffoldKey;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text("Account", style: AppStyle.appBarStyle),
          centerTitle: true,
          leading: IconButton(
            onPressed: () {
              scaffoldKey.currentState?.openDrawer();
            },
            icon: Icon(Icons.menu),
          ),
        ),
        body: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [
              SizedBox(height: 40),
              Center(child: AddPhote()),
              SizedBox(height: 16),
              Text("Abdelrahman Sabry", style: AppStyle.mediumStyle),
              SizedBox(height: 4),
              Text("abdelrahman.sabry@example.com", style: AppStyle.subtitle),
              SizedBox(height: 20),
              SizedBox(height: 16),
              Listtile(
                leading: Icons.person_2,
                title: "Edit Profile",
                onTap: () {},
              ),
              SizedBox(height: 16),
              Listtile(
                leading: Icons.inventory_2_outlined,
                title: "My Order",
                onTap: () {
                  context.pushNamed(RouteName.myorderName);
                },
              ),
              SizedBox(height: 16),
              Listtile(
                leading: Icons.support_agent_rounded,
                title: "Help Center",
                onTap: () {},
              ),
              SizedBox(height: 16),
              Listtile(
                leading: Icons.exit_to_app,
                title: "Log out",
                onTap: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}
