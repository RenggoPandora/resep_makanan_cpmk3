import 'package:get/get.dart';
import '../modules/home/home_page.dart';
import '../modules/recipe/recipe_detail_page.dart';
import '../modules/tips/tips_page.dart';
import '../modules/about/about_page.dart';
import '../modules/contact/contact_page.dart';

part 'app_routes.dart';

class AppPages {
  static const INITIAL = Routes.HOME;

  static final routes = [
    GetPage(name: Routes.HOME, page: () => HomePage()),
    GetPage(name: Routes.RECIPE_DETAIL, page: () => RecipeDetailPage()),
    GetPage(name: Routes.TIPS, page: () => TipsPage()),
    GetPage(name: Routes.ABOUT, page: () => AboutPage()),
    GetPage(name: Routes.CONTACT, page: () => ContactPage()),
  ];
}
