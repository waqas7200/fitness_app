import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

import '../../model/fyiness_model/Fitness_model.dart';


class FitnessController extends GetxController {
  var activities = <FitnessActivity>[].obs;
  var isLoading = true.obs;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  @override
  void onInit() {
    fetchActivities();
    super.onInit();
  }

  // Data Fetch Karna
  void fetchActivities() {
    _db.collection('activities').orderBy('date', descending: true).snapshots().listen((snapshot) {
      activities.value = snapshot.docs
          .map((doc) => FitnessActivity.fromMap(doc.data(), doc.id))
          .toList();
      isLoading.value = false;
    });
  }

  // Data Add Karna
  Future<void> addActivity(String type, int duration, int calories) async {
    FitnessActivity newActivity = FitnessActivity(
      type: type,
      duration: duration,
      calories: calories,
      date: DateTime.now(),
    );
    await _db.collection('activities').add(newActivity.toMap());
  }

  // Data Delete Karna
  Future<void> deleteActivity(String id) async {
    await _db.collection('activities').doc(id).delete();
  }

  // Calculate Total Calories
  int get totalCalories => activities.fold(0, (sum, item) => sum + item.calories);
}