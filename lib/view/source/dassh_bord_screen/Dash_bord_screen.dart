import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../controller/fitness_controller/Fitness_controller.dart';
import '../add_activity/Add_activity.dart';

class DashboardScreen extends StatelessWidget {
  final FitnessController controller = Get.put(FitnessController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Fitness Tracker"), centerTitle: true),
      body: Obx(() {
        if (controller.isLoading.value) return Center(child: CircularProgressIndicator());

        return Column(
          children: [
            _buildSummaryCard(),
            Expanded(
              child: ListView.builder(
                itemCount: controller.activities.length,
                itemBuilder: (context, index) {
                  final activity = controller.activities[index];
                  return ListTile(
                    leading: Icon(Icons.fitness_center, color: Colors.blue),
                    title: Text(activity.type),
                    subtitle: Text("${activity.duration} mins - ${activity.date.day}/${activity.date.month}"),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text("${activity.calories} kcal", style: TextStyle(fontWeight: FontWeight.bold)),
                        IconButton(
                          icon: Icon(Icons.delete, color: Colors.redAccent),
                          onPressed: () => _showDeleteDialog(context, activity.id!, activity.type),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.to(() => AddActivityScreen()),
        child: Icon(Icons.add),
      ),
    );
  }

  void _showDeleteDialog(BuildContext context, String id, String type) {
    Get.defaultDialog(
      title: "Delete Activity",
      middleText: "Are you sure you want to delete '$type'?",
      textConfirm: "Delete",
      textCancel: "Cancel",
      confirmTextColor: Colors.white,
      buttonColor: Colors.redAccent,
      onConfirm: () {
        controller.deleteActivity(id);
        Get.back();
      },
    );
  }

  Widget _buildSummaryCard() {
    return Card(
      margin: EdgeInsets.all(16),
      color: Colors.blueAccent,
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Text("Total Calories Burned", style: TextStyle(color: Colors.white, fontSize: 18)),
            SizedBox(height: 10),
            Text("${controller.totalCalories}", style: TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            LinearProgressIndicator(value: controller.totalCalories / 2000, backgroundColor: Colors.white24, color: Colors.orange),
          ],
        ),
      ),
    );
  }
}