import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'app_state.dart';
import 'web_mobile_frame.dart';
import '../core/theme.dart';
import '../features/role_selection/role_selection_screen.dart';

class AdevoLearningApp extends StatelessWidget {
  const AdevoLearningApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Adevo's AI-Powered Hospitality Training Platform",
      initialBinding: BindingsBuilder(() {
        Get.put(DemoState(), permanent: true);
      }),
      theme: buildTheme(),
      builder: (context, child) => WebMobileFrame(child: child ?? const SizedBox.shrink()),
      home: const RoleSelectionScreen(),
    );
  }
}
