import 'package:flutter/material.dart';

import '../../theme/shramashakti_theme.dart';

class BrandedLoader extends StatefulWidget {
  const BrandedLoader({required this.child, super.key});
  final Widget child;

  @override
  State<BrandedLoader> createState() => _BrandedLoaderState();
}

class _BrandedLoaderState extends State<BrandedLoader>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1200),
  );
  bool _show = true;

  @override
  void initState() {
    super.initState();
    _controller.forward().whenComplete(() {
      if (mounted) setState(() => _show = false);
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.value = 1;
      _show = false;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Stack(
    fit: StackFit.expand,
    children: [
      widget.child,
      if (_show)
        Positioned.fill(
          child: ColoredBox(
            color: ShramashaktiColors.deep,
            child: Center(
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, _) {
                  final progress = Curves.easeOutCubic.transform(
                    _controller.value,
                  );
                  return Opacity(
                    opacity: progress,
                    child: Transform.scale(
                      scale: .72 + .28 * Curves.easeOutBack.transform(progress),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 100,
                            height: 100,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: ShramashaktiColors.teal,
                              boxShadow: [
                                BoxShadow(
                                  color: ShramashaktiColors.aqua.withValues(
                                    alpha: .12 + .2 * progress,
                                  ),
                                  blurRadius: 25 + 25 * progress,
                                  spreadRadius: 2,
                                ),
                              ],
                              border: Border.all(
                                color: ShramashaktiColors.aqua.withValues(
                                  alpha: .4 + .4 * progress,
                                ),
                              ),
                            ),
                            child: const Icon(
                              Icons.handshake_rounded,
                              color: ShramashaktiColors.aqua,
                              size: 48,
                            ),
                          ),
                          const SizedBox(height: 23),
                          const Text(
                            'SHRAMASHAKTI',
                            style: TextStyle(
                              color: Colors.white,
                              letterSpacing: 3,
                              fontWeight: FontWeight.w800,
                              fontSize: 19,
                            ),
                          ),
                          const SizedBox(height: 7),
                          const Text(
                            'SMART DIGITAL LABOUR BANK',
                            style: TextStyle(
                              color: ShramashaktiColors.aqua,
                              letterSpacing: 2,
                              fontSize: 10,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ),
    ],
  );
}
