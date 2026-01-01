import 'package:admin/controllers/tele_controller.dart';
import 'package:admin/models/telescope_model.dart';
import 'package:admin/utils/constants.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../models/brand_model.dart';

class AddTelescopeController extends GetxController {
  final TeleController _teleController = Get.put(TeleController());
  final _formKey = GlobalKey<FormState>();

  get formKey => _formKey;
  final _modelController = TextEditingController();
  final _dimensionController = TextEditingController();
  final _weightController = TextEditingController();
  final _lenDiameterController = TextEditingController();
  final _priceController = TextEditingController();
  final _stockController = TextEditingController();
  Brand? brand;
  String? _imageLocalPath;
  String mountType = TelescopeUtils.mountList.first;
  String focusType = TelescopeUtils.focusList.first;
  String telescopeType = TelescopeUtils.typeList.first;

  get modelController => _modelController;

  get dimensionController => _dimensionController;

  get weightController => _weightController;

  get lenDiameterController => _lenDiameterController;

  get priceController => _priceController;

  get stockController => _stockController;

  String? get imageLocalPath => _imageLocalPath;


  saveInfo() async {
    if(_imageLocalPath == null) {
      Get.snackbar('Alert', 'This input image cant be empty');
    }
    if(_formKey.currentState!.validate()) {
      EasyLoading.show(status: 'Please wait');
      try {
        final image = await _teleController.uploadImage(_imageLocalPath!);
        final telescope = Telescope(
            model: _modelController.text,
            brand: brand!,
            type: telescopeType,
            dimension: _dimensionController.text,
            focusType: focusType,
            mountType: mountType,
            weightInPound: num.parse(_weightController.text),
            lenDiameterInMM: num.parse(_lenDiameterController.text),
            price: num.parse(_priceController.text),
            stock: num.parse(_stockController.text),
            thumbnail: image,
            additionalImage: []);
        await _teleController.addTelescope(telescope);
        EasyLoading.dismiss();
        Get.snackbar('Bravo', 'save successfully');
        resetField();
      } catch(error) {
        EasyLoading.dismiss();
        print(error.toString());
      }
    }
  }

  void getImage(ImageSource source) async {
    final image =
        await ImagePicker().pickImage(source: source, imageQuality: 50);
    if (image != null) {
      _imageLocalPath = image.path;
    }
  }

  void resetField() {
    _modelController.clear();
    _dimensionController.clear();
    _lenDiameterController.clear();
    _priceController.clear();
    _stockController.clear();
    _weightController.clear();
    _imageLocalPath == null;
    brand == null;
    telescopeType = TelescopeUtils.typeList.first;
    mountType = TelescopeUtils.mountList.first;
    focusType = TelescopeUtils.focusList.first;
    update();
  }


}