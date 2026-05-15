import 'package:get/get.dart';

import '../core/demo_data.dart';

class DemoState extends GetxController {
  final managerStep = 0.obs;
  final selectedDish = 0.obs;
  final staffDish = 2.obs;
  final xp = 2840.obs;
  final streak = 12.obs;
  final hindi = false.obs;
  final approved = <String>{
    for (final dish in demoDishes)
      if (dish.status.name == 'approved') dish.id,
  }.obs;
  final completed = <String>{}.obs;

  void goToStep(int step) {
    managerStep.value = step.clamp(0, 4);
  }

  void nextManagerStep() => goToStep(managerStep.value + 1);

  void selectDish(int index) {
    selectedDish.value = index;
  }

  void toggleApproval(String id) {
    approved.contains(id) ? approved.remove(id) : approved.add(id);
  }

  void toggleCompletion(String id) {
    if (completed.contains(id)) {
      completed.remove(id);
    } else {
      completed.add(id);
      reward();
    }
  }

  void setLanguage(bool value) {
    hindi.value = value;
  }

  void nextStaffDish() {
    staffDish.value = (staffDish.value + 1) % demoDishes.length;
  }

  void previousStaffDish() {
    staffDish.value =
        (staffDish.value - 1 + demoDishes.length) % demoDishes.length;
  }

  void reward() {
    xp.value += 45;
    streak.value += 1;
  }
}
