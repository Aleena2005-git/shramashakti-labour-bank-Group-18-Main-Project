import 'package:flutter/material.dart';

import '../theme/shramashakti_theme.dart';
import 'animations/motion_widgets.dart';
import 'illustrations/construction_team_illustration.dart';
import 'illustrations/happy_customer_illustration.dart';
import 'illustrations/work_scenes.dart';

class RoleOverview extends StatelessWidget {
  const RoleOverview({super.key});

  static const _roles = [
    (
      'CUSTOMER',
      'Find skilled help',
      'Customers use Shramashakti to discover local skills, describe the work they need and organise service requests.',
      WorkScene.customer,
      Icons.search_rounded,
    ),
    (
      'SKILLED WORKER',
      'Showcase your skills',
      'Workers can present their trade and experience, build a professional profile and connect with people seeking their skills.',
      WorkScene.skilledWorker,
      Icons.handyman_rounded,
    ),
    (
      'PLATFORM TEAM · PLANNED',
      'Keep the community supported',
      'The platform team helps maintain a dependable service and support its members. This role is informational here; no admin tools are included.',
      WorkScene.community,
      Icons.shield_outlined,
    ),
  ];

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final width = constraints.maxWidth >= 980
          ? 300.0
          : constraints.maxWidth >= 650
          ? (constraints.maxWidth - 18) / 2
          : constraints.maxWidth;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'WHO DOES WHAT',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: ShramashaktiColors.aqua,
              fontSize: 10,
              letterSpacing: 2.5,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 9),
          const Text(
            'Every role has a purpose',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 25,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 9),
          const Text(
            'Shramashakti is a shared space for the people who need work done and the people whose skills get it done.',
            textAlign: TextAlign.center,
            style: TextStyle(color: ShramashaktiColors.muted, height: 1.55),
          ),
          const SizedBox(height: 22),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 18,
            runSpacing: 18,
            children: [
              for (var index = 0; index < _roles.length; index++)
                ScrollReveal(
                  delay: Duration(milliseconds: index * 90),
                  offset: const Offset(0, .06),
                  child: HoverLiftCard(
                    child: _RoleCard(role: _roles[index], width: width),
                  ),
                ),
            ],
          ),
        ],
      );
    },
  );
}

class _RoleCard extends StatelessWidget {
  const _RoleCard({required this.role, required this.width});
  final (String, String, String, WorkScene, IconData) role;
  final double width;

  @override
  Widget build(BuildContext context) => Container(
    width: width,
    clipBehavior: Clip.antiAlias,
    decoration: BoxDecoration(
      color: const Color(0xFF0B4543),
      borderRadius: BorderRadius.circular(23),
      border: Border.all(color: ShramashaktiColors.aqua.withValues(alpha: .2)),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ScrollPixelReveal(
          child: role.$4 == WorkScene.customer
              ? const HappyCustomerIllustration(height: 160)
              : role.$4 == WorkScene.skilledWorker
              ? const ConstructionTeamIllustration(height: 160)
              : WorkSceneIllustration(scene: role.$4, height: 160),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(18, 17, 18, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(role.$5, color: ShramashaktiColors.aqua, size: 18),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      role.$1,
                      style: const TextStyle(
                        color: ShramashaktiColors.aqua,
                        letterSpacing: .9,
                        fontSize: 9,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 9),
              Text(
                role.$2,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 7),
              Text(
                role.$3,
                style: const TextStyle(
                  color: ShramashaktiColors.muted,
                  fontSize: 11,
                  height: 1.55,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
