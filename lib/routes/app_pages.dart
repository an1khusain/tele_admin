import 'package:admin/pages/add_tele_page.dart';
import 'package:admin/pages/brand_page.dart';
import 'package:admin/pages/dashboard_page.dart';
import 'package:admin/pages/description_page.dart';
import 'package:admin/pages/login_page.dart';
import 'package:admin/pages/view_details_page.dart';
import 'package:admin/pages/view_tele_page.dart';
import 'package:get/get.dart';

class AppPages {
  static const initial = '/login';

  static final routes = [
    GetPage(name: '/login', page: () => LoginPage()),
    GetPage(name: '/dashboard', page: () => DashboardPage()),
    GetPage(name: '/add-tele', page: () => AddTelePage()),
    GetPage(name: '/view-tele', page: () => ViewTelePage()),
    GetPage(name: '/brand-tele', page: () => BrandPage()),
    GetPage(name: '/viewDetails-tele', page: () => ViewDetailsPage()),
    GetPage(name: '/description-tele', page: () => DescriptionPage()),
  ];
}