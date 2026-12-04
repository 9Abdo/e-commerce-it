import 'package:material_ui/material_ui.dart';

import '../../../core/utils/color.dart';
import '../../../core/utils/constimage.dart';

import '../../Account/views/accountpage.dart';
import '../../cart/views/cartpage.dart';
import '../../favourite/views/favouritepage.dart';
import 'home_page_view.dart';

class MainHome extends StatefulWidget {
  const MainHome({super.key, required this.name, required this.email});
  final String? name;
  final String? email;

  @override
  State<MainHome> createState() => _HomepageState();
}

class _HomepageState extends State<MainHome> {
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  late List<Widget> screen;
  int currentindex = 0;

  @override
  void initState() {
    super.initState();

    screen = [
      HomePageView(scaffoldKey: scaffoldKey),
      FavoritePage(scaffoldKey: scaffoldKey),
      Cartpage(scaffoldKey: scaffoldKey),
      Accountpage(scaffoldKey: scaffoldKey),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        key: scaffoldKey,
        drawer: Drawer(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              ListTile(
                leading: CircleAvatar(
                  backgroundImage: AssetImage(Constimage.avaterImage),
                ),
                title: Text(widget.name ?? "Abdelrahman"),
                subtitle: Text(widget.email ?? "abdelrahman@example.com"),
              ),

              ListTile(
                leading: Icon(Icons.home, color: AppColor.primaryColor),
                title: Text('Home'),
                onTap: () {
                  Navigator.pop(context);
                  setState(() {
                    currentindex = 0;
                  });
                },
              ),

              ListTile(
                leading: Icon(Icons.favorite, color: AppColor.primaryColor),
                title: Text('Favourite'),
                onTap: () {
                  Navigator.pop(context);
                  setState(() {
                    currentindex = 1;
                  });
                },
              ),

              ListTile(
                leading: Icon(
                  Icons.shopping_cart_outlined,
                  color: AppColor.primaryColor,
                ),
                title: Text('Cart'),
                onTap: () {
                  Navigator.pop(context);
                  setState(() {
                    currentindex = 2;
                  });
                },
              ),

              ListTile(
                leading: Icon(
                  Icons.account_circle_outlined,
                  color: AppColor.primaryColor,
                ),
                title: Text('Account'),
                onTap: () {
                  Navigator.pop(context);
                  setState(() {
                    currentindex = 3;
                  });
                },
              ),
            ],
          ),
        ),

        body: IndexedStack(index: currentindex, children: screen),

        bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          onTap: (value) {
            setState(() {
              currentindex = value;
            });
          },
          currentIndex: currentindex,
          elevation: 0,
          selectedItemColor: AppColor.primaryColor,
          unselectedItemColor: AppColor.grayColor,
          showSelectedLabels: true,
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.favorite_outline),
              label: "Favorite",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.shopping_cart_outlined),
              label: "Cart",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.account_circle_outlined),
              label: "Account",
            ),
          ],
        ),
      ),
    );
  }
}
