import 'package:admin/pages/add_tele_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DashboardModel {
  final String title;
  final Image iconData;
  final String route;

  const DashboardModel({
    required this.title,
    required this.iconData,
    required this.route
});
}

List<DashboardModel> dashboardModelItems = [
  DashboardModel(title: 'Add Telescope', iconData: Image.asset('assets/icons/add.png'), route: '/add-tele'),
  DashboardModel(title: 'View Telescope', iconData: Image.asset('assets/icons/view-.png'), route: '/view-tele'),
  DashboardModel(title: 'Brands', iconData: Image.asset('assets/icons/brand.png'), route: '/brand-tele'),
];
