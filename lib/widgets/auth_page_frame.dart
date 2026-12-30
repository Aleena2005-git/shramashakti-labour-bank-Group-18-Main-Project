import 'package:flutter/material.dart';

import '../theme/shramashakti_theme.dart';
import 'animations/motion_widgets.dart';

class AuthPageFrame extends StatelessWidget {
  const AuthPageFrame({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.child,
    super.key,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Widget child;

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: Colors.transparent,
    body: AquaBackdrop(
      child: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
                child: IconButton.filledTonal(
                  tooltip: 'Go back',
                  onPressed: () => Navigator.maybePop(context),
                  icon: const Icon(Icons.arrow_back_rounded),
                ),
              ),
            ),
            Expanded(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 30),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 490),
                    child: AnimatedEntrance(
                      child: Container(
                        padding: const EdgeInsets.all(28),
                        decoration: BoxDecoration(
                          color: const Color(0xFF0B4543).withValues(alpha: .88),
                          borderRadius: BorderRadius.circular(28),
                          border: Border.all(
                            color: ShramashaktiColors.aqua.withValues(
                              alpha: .2,
                            ),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: ShramashaktiColors.aqua.withValues(
                                alpha: .08,
                              ),
                              blurRadius: 35,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Center(
                              child: Container(
                                width: 60,
                                height: 60,
                                decoration: BoxDecoration(
                                  color: ShramashaktiColors.aqua.withValues(
                                    alpha: .12,
                                  ),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  icon,
                                  color: ShramashaktiColors.aqua,
                                  size: 30,
                                ),
                              ),
                            ),
                            const SizedBox(height: 18),
                            Text(
                              title,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 27,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              subtitle,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: ShramashaktiColors.muted,
                                height: 1.5,
                              ),
                            ),
                            const SizedBox(height: 26),
                            child,
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
