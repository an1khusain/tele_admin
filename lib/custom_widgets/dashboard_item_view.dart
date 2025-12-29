import 'package:admin/models/dashboard_model.dart';
import 'package:flutter/material.dart';

class DashboardItemView extends StatelessWidget {
  final DashboardModel model;
  final Function(String) onPress;
  const DashboardItemView({
    super.key,
    required this.model,
    required this.onPress,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onPress(model.route),
      child: Card(
          color: Colors.grey[300],
          child: Column(
            children: [
              SizedBox(height: 20),
              SizedBox(
                height: 100,
                width: 100,
                child: model.iconData,
              ),
              SizedBox(height: 10),
              Text(model.title, style: Theme.of(context).textTheme.titleMedium,),

            ],
          )
      ),
    );
  }
}
