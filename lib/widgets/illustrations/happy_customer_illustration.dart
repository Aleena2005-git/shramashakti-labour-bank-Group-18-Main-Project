import 'package:flutter/material.dart';

import 'work_scenes.dart';

class HappyCustomerIllustration extends StatelessWidget {
  const HappyCustomerIllustration({this.height, super.key});

  final double? height;

  @override
  Widget build(BuildContext context) {
    return WorkSceneIllustration(
      scene: WorkScene.customer,
      height: height,
    );
  }
}
