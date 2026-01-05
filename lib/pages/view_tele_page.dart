import 'package:admin/controllers/tele_controller.dart';
import 'package:admin/pages/view_details_page.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ViewTelePage extends StatefulWidget {
  const ViewTelePage({super.key});

  @override
  State<ViewTelePage> createState() => _ViewTelePageState();
}

class _ViewTelePageState extends State<ViewTelePage> {
  final TeleController _teleController = Get.put(TeleController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("View Page")),
      body: GetBuilder<TeleController>(
        builder: (_) => _teleController.telescopeList.isEmpty
          ? Center(child: Text('No Telescope Found'))
          : ListView.builder(
              itemCount: _teleController.telescopeList.length,
              itemBuilder: (ctx, index) {
                final telescope = _teleController.telescopeList[index];
                return Dismissible(
                  key: Key(telescope.id!),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    alignment: Alignment.centerRight,
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    color: Colors.red,
                    child: Icon(Icons.delete, color: Colors.white),
                  ),
                    onDismissed: (_) async {
                      await _teleController.deleteTelescope(telescope);
                      setState(() {
                      });
                      Get.snackbar('Deleted', 'Successfully');
                    },
                  child: InkWell(
                    onTap: () {
                      Get.toNamed('/viewDetails-tele', arguments: telescope.id);
                    },
                    child: Card(
                      elevation: 0,
                      color: Colors.transparent,
                      child: Row(
                        children: [
                          CachedNetworkImage(
                            width: 100,
                            height: 100,
                            fit: BoxFit.cover,
                            imageUrl: telescope.thumbnail.downloadUrl,
                            placeholder:
                                (ctx, url) => const Center(
                                  child: CircularProgressIndicator(),
                                ),
                          ),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    telescope.brand.name,
                                    style: TextStyle(fontSize: 25),
                                  ),
                                  Text(
                                    telescope.model,
                                    style: TextStyle(
                                      color: Colors.grey,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
      ),
    );
  }
}
