import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../controller/fitness_controller/Fitness_controller.dart';


class AddActivityScreen extends StatelessWidget {
  final FitnessController controller = Get.find();
  final typeController = TextEditingController();
  final durationController = TextEditingController();
  final caloriesController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Log Activity")),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(controller: typeController, decoration: InputDecoration(labelText: "Exercise Type (e.g. Yoga)")),
            TextField(controller: durationController, decoration: InputDecoration(labelText: "Duration (mins)"), keyboardType: TextInputType.number),
            TextField(controller: caloriesController, decoration: InputDecoration(labelText: "Calories Burned"), keyboardType: TextInputType.number),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                controller.addActivity(
                  typeController.text,
                  int.parse(durationController.text),
                  int.parse(caloriesController.text),
                );
                Get.back();
              },
              child: Text("Save Activity"),
            )
          ],
        ),
      ),
    );
  }
}