import 'package:admin/controllers/add_controller.dart';
import 'package:admin/controllers/tele_controller.dart';
import 'package:admin/custom_widgets/image_holder_view.dart';
import 'package:admin/models/telescope_model.dart';
import 'package:admin/utils/constants.dart';
import 'package:admin/utils/helper_function.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class ViewDetailsPage extends StatefulWidget {
  final String id;

  const ViewDetailsPage({super.key, required this.id});

  @override
  State<ViewDetailsPage> createState() => _ViewDetailsPageState();
}

class _ViewDetailsPageState extends State<ViewDetailsPage> {
  final TeleController _teleController = Get.find<TeleController>();
  late Telescope telescope;

  @override
  void didChangeDependencies() {
    telescope = _teleController.findTelescopeById(widget.id);
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(telescope.model)),
      body: ListView(
        padding: EdgeInsets.all(4.0),
        children: [
          CachedNetworkImage(
            width: double.maxFinite,
            height: 200,
            imageUrl: telescope.thumbnail.downloadUrl,
            placeholder:
                (ctx, url) => const Center(child: CircularProgressIndicator()),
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
                          style: TextStyle(color: Colors.black54, fontSize: 18),
                        ),
                      ),
                    ),
                  ...telescope.additionalImage.map((image) => ImageHolderView(
                      imageModel: image,
                      onImagePress: () {

                      }))
                ],
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white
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
            title: Text('Sales price with Discount $currentCurrency${priceAfterDiscount(
                telescope.price, telescope.discount)}'),
            trailing: IconButton(onPressed: () {
              showSingleTextFieldDialog(
                  context: context,
                  title: 'Edit price',
                  onPress: (value) {
                    _teleController.updateTelescopeField(
                        telescope.id!, 'price', value);
                    telescope.price = num.parse(value);
                  });
            }, icon: Icon(Icons.edit)),
          ),
          ListTile(
            title: Text('Discount'),
            subtitle: Text('$currentCurrency${telescope.discount}'),
            trailing: IconButton(onPressed: () {
              showSingleTextFieldDialog(
                  context: context,
                  title: 'Edit discount',
                  onPress: (value) {
                    _teleController.updateTelescopeField(
                        telescope.id!, 'discount', value);
                    telescope.discount = num.parse(value);
                  });
            }, icon: Icon(Icons.edit)),
          ),
          ListTile(
            title: Text('Stock'),
            subtitle: Text('${telescope.stock}'),
            trailing: IconButton(onPressed: () {
              showSingleTextFieldDialog(
                  context: context,
                  title: 'Edit Stock',
                  onPress: (value) {
                    _teleController.updateTelescopeField(
                        telescope.id!, 'stock', value);
                    telescope.stock = num.parse(value);
                    });
            }, icon: Icon(Icons.edit)),
          ),
        ],
      ),
    );
  }

  void getImage(ImageSource source) async {
    final file = await ImagePicker().pickImage(source: source, imageQuality: 50);
    if (file != null) {
      EasyLoading.show(status: 'Please wait');
      final newImage = await _teleController.uploadImage(file.path);
      telescope.additionalImage.add(newImage);
      _teleController.updateTelescopeField(
          telescope.id!,
          'additionalImage',
          toImageMapList(
              telescope.additionalImage))
          .then((value) {
            EasyLoading.dismiss();
            GetSnackBar(title: 'Image Added', message: 'Done');
            setState(() {

            });
      })
      .catchError((onError) {
        EasyLoading.dismiss();
        GetSnackBar(title: 'Failed', message: 'Try again!');
      });
    }
  }
}
