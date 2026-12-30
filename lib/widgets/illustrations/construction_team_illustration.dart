import 'package:flutter/material.dart';

import 'work_scenes.dart';

class ConstructionTeamIllustration extends StatelessWidget {
  const ConstructionTeamIllustration({required this.height, super.key});

  final double height;

  @override
  Widget build(BuildContext context) => WorkSceneIllustration(
    scene: WorkScene.skilledWorker,
    height: height,
  );
}
