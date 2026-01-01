import 'package:admin/models/image_model.dart';
import 'package:flutter/material.dart';

String priceAfterDiscount(num price, num discount) =>
  (price - (price * discount / 100)).toStringAsFixed(2);

List<Map<String, dynamic>> toImageMapList(List<ImageModel> imageModels) {
  return List.generate(imageModels.length, (index) => imageModels[index].toJson());
}

showSingleTextFieldDialog ({
  required BuildContext context,
  required String title,
  String pstBtnText = 'OK',
  String negBtnText = 'CLOSE',
  required Function(String) onPress,
}) {
  final TextEditingController controller = TextEditingController();
  showDialog(context: context, builder: (context) => AlertDialog(
    title: Center(child: Text(title),),
    content: Padding(padding: EdgeInsets.all(15.0),
    child: TextFormField(
      controller: controller,
      autofocus: true,
      decoration: InputDecoration(
        hintText: title,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
      ),
    ),
    ),
    actions: [
      TextButton(onPressed: () => Navigator.pop(context), child: Text(negBtnText)),
      TextButton(onPressed: () {
        onPress(controller.text);
        Navigator.pop(context);
      }, child: Text(pstBtnText))
    ],
    ),
  );
}