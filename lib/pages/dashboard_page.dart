import 'package:admin/controllers/getx_controller.dart';
import 'package:admin/custom_widgets/dashboard_item_view.dart';
import 'package:admin/models/dashboard_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../auth/auth_service.dart';
import '../routes/app_pages.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final AuthController _authController = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Dashboard'),
        actions: [
          IconButton(
            onPressed: () async {
              await AuthService.logout().then((value) => confirmLogout());
            },
            icon: Icon(Icons.logout),
          ),
        ],
      ),
      body: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
        ),
        itemCount: dashboardModelItems.length,
        shrinkWrap: true,
        itemBuilder: (ctx, index) {
          final item = dashboardModelItems[index];
          return DashboardItemView(model: item, onPress: (value) => Get.toNamed(value));
        },
      ),
    );
  }

  void confirmLogout() {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: Text('Logout'),
            content: Text('Are you sure want to logout?'),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text('No'),
              ),
              TextButton(
                onPressed: () async {
                  await _authController.logout();
                },
                child: Text('Yes'),
              ),
            ],
          ),
    );
  }
}
