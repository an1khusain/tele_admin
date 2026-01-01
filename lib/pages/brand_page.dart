import 'package:admin/controllers/tele_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../utils/helper_function.dart';

class BrandPage extends StatelessWidget {
  const BrandPage({super.key});


  @override
  Widget build(BuildContext context) {
    final TeleController _teleController = Get.put(TeleController());
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showSingleTextFieldDialog(
            context: context,
            title: 'Add Brand',
            onPress: (value) => _teleController.addBrand(value),
          );
        },
        child: Icon(Icons.add, color: Colors.black),
      ),
      appBar: AppBar(title: Text('${_teleController.brandList.length}'), centerTitle: true),
      body: GetBuilder<TeleController>(
        builder: (_) => _teleController.brandList.isEmpty
            ? Center(child: Text('No Brand Found'))
            : ListView.builder(
          itemCount: _teleController.brandList.length,
          itemBuilder: (ctx, index) {
            final brand = _teleController.brandList[index];
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: ListTile(tileColor: Colors.grey[200],
                onTap: () {},
                title: Text(
                  brand.name,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
            );
          },
        ),

      ),
    );
  }
}
