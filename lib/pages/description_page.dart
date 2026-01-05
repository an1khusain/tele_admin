import 'package:admin/controllers/tele_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';

class DescriptionPage extends StatefulWidget {
  const DescriptionPage({super.key});

  @override
  State<DescriptionPage> createState() => _DescriptionPageState();
}

class _DescriptionPageState extends State<DescriptionPage> {
  final TeleController _teleController = Get.put(TeleController());
  final TextEditingController _descripController = TextEditingController();
  String? description;
  String? id;

  @override
  void initState() {
    id = Get.arguments as String?;
    super.initState();
  }

  @override
  void didChangeDependencies() {
    if (id != null) {
      description = _teleController.findTelescopeById(id!).description;
    }
    if (description != null) {
      _descripController.text = description!;
    }
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Description'),
        actions: [
          IconButton(onPressed: _saveDescription, icon: Icon(Icons.save)),
        ],
      ),
      body: Container(
        padding: EdgeInsets.all(10.0),
        height: double.infinity,
        color: Colors.grey[300],
        child: TextField(
          controller: _descripController,
          maxLines: 1000,
          autofocus: true,
          decoration: InputDecoration(border: OutlineInputBorder()),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _descripController.dispose();
    super.dispose();
  }

  void _saveDescription() {
    if (_descripController.text.isEmpty) {
      GetSnackBar(title: 'Text Field is empty');
      return;
    }
    EasyLoading.show(status: 'Please Wait');
    _teleController
        .updateTelescopeField(id!, 'description', _descripController.text)
        .then((value) {
          Get.snackbar('Description Updated', 'Successfully');
          EasyLoading.dismiss();
          Get.toNamed('/viewDetails-tele', arguments: id);
        })
        .catchError((onError) {
          EasyLoading.dismiss();
        });
  }
}
