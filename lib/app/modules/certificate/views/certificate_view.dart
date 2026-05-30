import 'package:finsight_app/app/widgets/navigation/base_layout.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/certificate_controller.dart';

class CertificateView extends GetView<CertificateController> {
  const CertificateView({super.key});
  @override
  Widget build(BuildContext context) {
    return BaseLayout(
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'CertificateView is working',
              style: TextStyle(fontSize: 20),
            ),
          ],
        ),
      ),
    );
  }
}
