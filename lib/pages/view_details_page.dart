import 'package:admin/controllers/add_controller.dart';
import 'package:admin/controllers/tele_controller.dart';
import 'package:admin/custom_widgets/image_holder_view.dart';
import 'package:admin/models/image_model.dart';
import 'package:admin/models/telescope_model.dart';
import 'package:admin/utils/constants.dart';
import 'package:admin/utils/helper_function.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';
import 'package:image_picker/image_picker.dart';

class ViewDetailsPage extends StatefulWidget {

  const ViewDetailsPage({super.key});

  @override
  State<ViewDetailsPage> createState() => _ViewDetailsPageState();
}

class _ViewDetailsPageState extends State<ViewDetailsPage> {
  final TeleController _teleController = Get.find<TeleController>();
  late Telescope telescope;
  late String id;

  @override
  void initState() {
    id = Get.arguments;
    super.initState();
  }

  @override
  void didChangeDependencies() {
    telescope = _teleController.findTelescopeById(id);
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(telescope.model)),
      body: GetBuilder<TeleController>(
        builder: (_) {
          return ListView(
            padding: EdgeInsets.all(4.0),
            children: [
              CachedNetworkImage(
                width: double.maxFinite,
                height: 200,
                imageUrl: telescope.thumbnail.downloadUrl,
                placeholder:
                    (ctx, url) =>
                        const Center(child: CircularProgressIndicator()),
                errorWidget: (ctx, url, error) => Icon(Icons.error),
              ),
              SizedBox(height: 20),
              SizedBox(
                height: 70,
                width: MediaQuery.of(context).size.width,
                child: Card(
                  child: ListView(
                    padding: const EdgeInsets.all(4),
                    scrollDirection: Axis.horizontal,
                    children: [
                      FloatingActionButton.small(
                        onPressed: () {
                          getImage(ImageSource.gallery);
                        },
                        backgroundColor: Colors.grey[300],
                        tooltip: 'Add additional images',
                        child: Icon(Icons.add),
                      ),
                      if (telescope.additionalImage.isEmpty)
                        Padding(
                          padding: EdgeInsets.all(4.0),
                          child: Center(
                            child: Text(
                              'Add other images',
                              style: TextStyle(
                                color: Colors.black54,
                                fontSize: 18,
                              ),
                            ),
                          ),
                        ),
                      ...telescope.additionalImage.map(
                        (image) => ImageHolderView(
                          imageModel: image,
                          onImagePress: () {
                            showImageInDialog(image);
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  telescope.description == null ?
                      Get.toNamed('/description-tele', arguments: telescope.id) :
                      showDescriptionDialog();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                ),
                child:
                    telescope.description == null
                        ? Text('Add description')
                        : Text('Show description'),
              ),
              SizedBox(height: 15),
              ListTile(
                title: Text(telescope.brand.name),
                subtitle: Text(telescope.model),
              ),
              ListTile(
                title: Text('Sales price with Discount'),
                subtitle: Row(
                  children: [
                    Text(
                      currentCurrency,
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      priceAfterDiscount(telescope.price, telescope.discount),
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(width: 5),
                    Text(
                      "\$${telescope.price.toStringAsFixed(2)}",
                      style: TextStyle(decoration: TextDecoration.lineThrough),
                    ),
                  ],
                ),
                trailing: IconButton(
                  onPressed: () {
                    showSingleTextFieldDialog(
                      context: context,
                      title: 'Edit price',
                      onPress: (value) {
                        _teleController.updateTelescopeField(
                          telescope.id!,
                          'price',
                          value,
                        );
                        telescope.price = num.parse(value);
                      },
                    );
                  },
                  icon: Icon(Icons.edit),
                ),
              ),
              ListTile(
                title: Text('Discount'),
                subtitle: Text('${telescope.discount}%'),
                trailing: IconButton(
                  onPressed: () {
                    showSingleTextFieldDialog(
                      context: context,
                      title: 'Edit discount',
                      onPress: (value) {
                        _teleController.updateTelescopeField(
                          telescope.id!,
                          'discount',
                          value,
                        );
                        telescope.discount = num.parse(value);
                      },
                    );
                  },
                  icon: Icon(Icons.edit),
                ),
              ),
              ListTile(
                title: Text('Stock'),
                subtitle: Text('${telescope.stock}'),
                trailing: IconButton(
                  onPressed: () {
                    showSingleTextFieldDialog(
                      context: context,
                      title: 'Edit Stock',
                      onPress: (value) {
                        _teleController.updateTelescopeField(
                          telescope.id!,
                          'stock',
                          value,
                        );
                        telescope.stock = num.parse(value);
                      },
                    );
                  },
                  icon: Icon(Icons.edit),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  void getImage(ImageSource source) async {
    final file = await ImagePicker().pickImage(
      source: source,
      imageQuality: 50,
    );
    if (file != null) {
      EasyLoading.show(status: 'Please wait');
      final newImage = await _teleController.uploadImage(file.path);
      telescope.additionalImage.add(newImage);
      _teleController
          .updateTelescopeField(
            telescope.id!,
            'additionalImage',
            toImageMapList(telescope.additionalImage),
          )
          .then((value) {
            EasyLoading.dismiss();
            GetSnackBar(title: 'Image Added', message: 'Done');
            setState(() {});
          })
          .catchError((onError) {
            EasyLoading.dismiss();
            GetSnackBar(title: 'Failed', message: 'Try again!');
          });
    }
  }

  void showImageInDialog(ImageModel image) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            content: CachedNetworkImage(
              fit: BoxFit.contain,
              height: MediaQuery.of(context).size.height / 3,
              imageUrl: image.downloadUrl,
              placeholder:
                  (ctx, url) =>
                      const Center(child: CircularProgressIndicator()),
              errorWidget: (ctx, url, error) => Icon(Icons.error),
            ),
            actions: [
              IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: Icon(Icons.close),
              ),
              IconButton(
                onPressed: () async {
                  Navigator.pop(context);
                  EasyLoading.show(status: 'Please wait');
                  try {
                    await _teleController.deleteImage(telescope.id!, image);
                    telescope.additionalImage.remove(image);
                    await _teleController.updateTelescopeField(
                      telescope.id!,
                      'additionalImage',
                      toImageMapList(telescope.additionalImage),
                    );
                    EasyLoading.dismiss();
                    setState(() {});
                  } catch (error) {
                    EasyLoading.dismiss();
                    print(error);
                  }
                },
                icon: Icon(Icons.delete, color: Colors.red),
              ),
            ],
          ),
    );
  }

  showDescriptionDialog() {
    showDialog(context: context, builder: (context) => AlertDialog(
      title: Text(telescope.model),
      content: SingleChildScrollView(
        child: Text(telescope.description!),
      ),
      actions: [
        TextButton(onPressed: () {
          Navigator.pop(context);
          Get.toNamed('/description-tele', arguments: telescope.id);
        }, child: Text('Edit')),
        TextButton(onPressed: () {
          Navigator.pop(context);
        }, child: Text('Cancel')),
      ],
    ));
  }
}
