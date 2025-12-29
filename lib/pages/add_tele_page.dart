import 'dart:io';
import 'package:admin/controllers/add_controller.dart';
import 'package:admin/controllers/tele_controller.dart';
import 'package:admin/custom_widgets/radio_group.dart';
import 'package:admin/utils/constants.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../models/brand_model.dart';

class AddTelePage extends StatefulWidget {
  const AddTelePage({super.key});

  @override
  State<AddTelePage> createState() => _AddTelePageState();
}

class _AddTelePageState extends State<AddTelePage> {
  final AddTelescopeController addTelescopeController = Get.put(
    AddTelescopeController(),
  );
  final TeleController teleController = Get.put(TeleController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            title: Text('Add Telescope'),
            // This is your app bar title
            floating: true,
            // Makes it reappear when scrolling up
            snap: true,
            // Snaps into view when scrolling stops
            expandedHeight: 50,
            pinned: false,
            // Height when expanded
          ),

          SliverToBoxAdapter(
            child: Form(
              key: addTelescopeController.formKey,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Card(
                      child: GetBuilder<AddTelescopeController>(
                        builder: (_) => Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            addTelescopeController.imageLocalPath == null
                                ? Image.asset(
                                  'assets/images/pictures.png',
                                  height: 100,
                                )
                                : Image.file(
                                  File(addTelescopeController.imageLocalPath!),
                                  width: 100,
                                  height: 100,
                                ),
                            SizedBox(height: 10),
                            Text(
                              'Import telescope image\nfrom',
                              textAlign: TextAlign.center,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            SizedBox(height: 15),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                TextButton.icon(
                                  onPressed: () {
                                    addTelescopeController.getImage(
                                      ImageSource.camera,
                                    );
                                  },
                                  label: Text('Camera'),
                                  icon: Image.asset(
                                    'assets/images/camera.png',
                                    height: 20,
                                  ),
                                ),
                                TextButton.icon(
                                  onPressed: () {
                                    addTelescopeController.getImage(
                                      ImageSource.gallery,
                                    );
                                  },
                                  label: Text('Gallery'),
                                  icon: Image.asset(
                                    'assets/images/gallery.png',
                                    height: 20,
                                    width: 20,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Card(
                      child: Padding(
                        padding: EdgeInsets.all(8),
                        child: GetBuilder<TeleController>(
                          builder:
                              (_) => DropdownButtonFormField<Brand>(
                                decoration: InputDecoration(
                                  border: InputBorder.none,
                                ),
                                hint: Text('Select the Brand'),
                                isExpanded: true,
                                value: addTelescopeController.brand,
                                validator: (value) {
                                  if (value == null) {
                                    return 'Please select the brand';
                                  }
                                  return null;
                                },
                                items:
                                    teleController.brandList
                                        .map(
                                          (item) => DropdownMenuItem<Brand>(
                                            value: item,
                                            child: Text(item.name),
                                          ),
                                        )
                                        .toList(),
                                onChanged: (value) {
                                  addTelescopeController.brand = value;
                                },
                              ),
                        ),
                      ),
                    ),
                  ),
                  RadioButtonGroup(
                    label: 'Select telescope type',
                    groupValue: addTelescopeController.telescopeType,
                    items: TelescopeUtils.typeList,
                    onSelectedItem: (value) {
                      addTelescopeController.telescopeType = value;
                    },
                  ),
                  RadioButtonGroup(
                    label: 'Select mount type',
                    groupValue: addTelescopeController.mountType,
                    items: TelescopeUtils.mountList,
                    onSelectedItem: (value) {
                      addTelescopeController.mountType = value;
                    },
                  ),
                  RadioButtonGroup(
                    label: 'Select focus type',
                    groupValue: addTelescopeController.focusType,
                    items: TelescopeUtils.focusList,
                    onSelectedItem: (value) {
                      addTelescopeController.focusType = value;
                    },
                  ),

                  Padding(
                    padding: EdgeInsets.all(10.0),
                    child: TextFormField(
                      controller: addTelescopeController.modelController,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        filled: true,
                        labelText: 'Model',
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'This Field must not be empty';
                        }
                        return null;
                      },
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(10.0),
                    child: TextFormField(
                      controller: addTelescopeController.dimensionController,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        filled: true,
                        labelText: 'Dimension',
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'This Field must not be empty';
                        }
                        return null;
                      },
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(10.0),
                    child: TextFormField(
                      controller: addTelescopeController.weightController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        filled: true,
                        labelText: 'Weight(lb)',
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'This Field must not be empty';
                        }
                        return null;
                      },
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(10.0),
                    child: TextFormField(
                      controller: addTelescopeController.lenDiameterController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        filled: true,
                        labelText: 'Len diameter',
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'This Field must not be empty';
                        }
                        return null;
                      },
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(10.0),
                    child: TextFormField(
                      controller: addTelescopeController.priceController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        filled: true,
                        labelText: 'Price(\$)',
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'This Field must not be empty';
                        }
                        return null;
                      },
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(10.0),
                    child: TextFormField(
                      controller: addTelescopeController.stockController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        filled: true,
                        labelText: 'Stock Amount',
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'This Field must not be empty';
                        }
                        return null;
                      },
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(15),
                    child: Center(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          foregroundColor: Colors.white,
                          backgroundColor: Colors.blue,
                        ),
                        onPressed: () async {
                          await addTelescopeController.saveInfo();
                        },
                        child: Text('Save'),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
