import '../../feature/home/model/productmodel.dart';
import '../../feature/order/views/order_page_view.dart';
import '../../feature/home/views/main_home.dart';

import 'package:go_router/go_router.dart';

import '../../feature/auth/views/loginpage.dart';
import '../../feature/auth/views/registerpage.dart';
import '../../feature/onboarding/onbording.dart';
import '../../feature/productdetails/views/product_details.dart';
import 'const_route.dart';

GoRouter goRouter = GoRouter(
  initialLocation: RoutePath.mainHomePath,

  routes: [
    GoRoute(
      path: RoutePath.onbordingPath,
      name: RouteName.onbordingName,
      builder: (context, state) {
        return Onbording();
      },
    ),
    GoRoute(
      path: RoutePath.loginPath,
      name: RouteName.loginName,
      builder: (context, state) {
        return Loginpage();
      },
    ),
    GoRoute(
      path: RoutePath.registerPath,
      name: RouteName.registerName,
      builder: (context, state) {
        return Registerpage();
      },
    ),
    GoRoute(
      path: RoutePath.mainHomePath,
      name: RouteName.mainHomeName,
      builder: (context, state) {
        final userData =
            state.extra as List<String>? ??
            ["Abdelrahman", "abdelrahman@example.com"];

        return MainHome(name: userData[0], email: userData[1]);
      },
    ),
    GoRoute(
      path: RoutePath.productdetailsPath,
      name: RouteName.productdetailsName,
      builder: (context, state) {
        Productmodel productmodel = state.extra as Productmodel;
        return ProductDetails(productmodel: productmodel);
      },
    ),

    GoRoute(
      path: RoutePath.myorderPath,
      name: RouteName.myorderName,
      builder: (context, state) {
        return OrderPageView();
      },
    ),
  ],
);
