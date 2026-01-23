import 'package:flutter/material.dart';

import '../widgets/app_error_widget.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppErrorWidget(errorText: "errorText", retryFunction: () {}),
    );
  }
}
