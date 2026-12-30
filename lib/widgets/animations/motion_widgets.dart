import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

import '../../theme/shramashakti_theme.dart';

class AnimatedEntrance extends StatefulWidget {
  const AnimatedEntrance({
    required this.child,
    this.delay = Duration.zero,
    this.duration = const Duration(milliseconds: 650),
    this.offset = const Offset(0, .08),
    super.key,
  });

  final Widget child;
  final Duration delay;
  final Duration duration;
  final Offset offset;

  @override
  State<AnimatedEntrance> createState() => _AnimatedEntranceState();
}

class ScrollReveal extends StatefulWidget {
  const ScrollReveal({
    required this.child,
    this.delay = Duration.zero,
    this.offset = const Offset(0, .07),
    this.onReveal,
    super.key,
  });

  final Widget child;
  final Duration delay;
  final Offset offset;
  final VoidCallback? onReveal;

  @override
  State<ScrollReveal> createState() => _ScrollRevealState();
}

class _ScrollRevealState extends State<ScrollReveal>
    with SingleTickerProviderStateMixin {
  final _childKey = GlobalKey();
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 720),
  );
  ScrollPosition? _position;
  bool _revealed = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final position = Scrollable.maybeOf(context)?.position;
    if (_position != position) {
      _position?.removeListener(_checkVisibility);
      _position = position;
      _position?.addListener(_checkVisibility);
    }
    if (MediaQuery.disableAnimationsOf(context)) {
      _reveal(immediate: true);
    } else {
      WidgetsBinding.instance.addPostFrameCallback((_) => _checkVisibility());
    }
  }

  void _checkVisibility() {
    if (_revealed || !mounted || _position == null) return;
    final object = _childKey.currentContext?.findRenderObject();
    if (object is! RenderBox || !object.attached) return;
    final viewport = RenderAbstractViewport.maybeOf(object);
    if (viewport == null) return;
    final offset = viewport.getOffsetToReveal(object, 0).offset;
    final top = offset - _position!.pixels;
    final bottom = top + object.size.height;
    if (bottom > 0 && top < _position!.viewportDimension) _reveal();
  }

  void _reveal({bool immediate = false}) {
    if (_revealed || !mounted) return;
    _revealed = true;
    widget.onReveal?.call();
    if (immediate) {
      _controller.value = 1;
    } else if (widget.delay == Duration.zero) {
      _controller.forward();
    } else {
      Future<void>.delayed(widget.delay, () {
        if (mounted) _controller.forward();
      });
    }
    _position?.removeListener(_checkVisibility);
  }

  @override
  void dispose() {
    _position?.removeListener(_checkVisibility);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) => _checkVisibility());
    final opacity = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    final slide = Tween<Offset>(
      begin: widget.offset,
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));
    return FadeTransition(
      opacity: opacity,
      child: SlideTransition(
        position: slide,
        child: KeyedSubtree(key: _childKey, child: widget.child),
      ),
    );
  }
}

class PixelReveal extends StatefulWidget {
  const PixelReveal({
    required this.child,
    this.columns = 14,
    this.active = true,
    super.key,
  });
  final Widget child;
  final int columns;
  final bool active;

  @override
  State<PixelReveal> createState() => _PixelRevealState();
}

class _PixelRevealState extends State<PixelReveal>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 850),
  );

  @override
  void initState() {
    super.initState();
    if (widget.active) _controller.forward();
  }

  @override
  void didUpdateWidget(covariant PixelReveal oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.active && !oldWidget.active) {
      if (MediaQuery.disableAnimationsOf(context)) {
        _controller.value = 1;
      } else {
        _controller.forward(from: 0);
      }
    } else if (!widget.active && oldWidget.active) {
      _controller.reset();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) _controller.value = 1;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Stack(
    fit: StackFit.passthrough,
    children: [
      widget.child,
      Positioned.fill(
        child: IgnorePointer(
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, _) => CustomPaint(
              painter: _PixelDissolvePainter(
                progress: widget.active
                    ? Curves.easeInOutCubic.transform(_controller.value)
                    : 1,
                columns: widget.columns,
                color: ShramashaktiColors.aqua,
              ),
            ),
          ),
        ),
      ),
    ],
  );
}

class ScrollPixelReveal extends StatefulWidget {
  const ScrollPixelReveal({required this.child, super.key});
  final Widget child;

  @override
  State<ScrollPixelReveal> createState() => _ScrollPixelRevealState();
}

class _ScrollPixelRevealState extends State<ScrollPixelReveal> {
  bool _visible = false;

  void _activatePixels() {
    if (_visible) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) setState(() => _visible = true);
    });
  }

  @override
  Widget build(BuildContext context) => ScrollReveal(
    onReveal: _activatePixels,
    child: PixelReveal(active: _visible, child: widget.child),
  );
}

class _PixelDissolvePainter extends CustomPainter {
  const _PixelDissolvePainter({
    required this.progress,
    required this.columns,
    required this.color,
  });

  final double progress;
  final int columns;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty || progress >= 1) return;
    final rows = (columns * size.height / size.width).ceil();
    final cellWidth = size.width / columns;
    final cellHeight = size.height / rows;
    final paint = Paint()..color = color;
    for (var y = 0; y < rows; y++) {
      for (var x = 0; x < columns; x++) {
        final order =
            ((x * 73 + y * 37 + x * y * 11) % (columns * rows)) /
            (columns * rows);
        if (order < progress) continue;
        paint.color = color.withValues(alpha: .12 + .14 * (1 - progress));
        canvas.drawRect(
          Rect.fromLTWH(
            x * cellWidth,
            y * cellHeight,
            cellWidth + .5,
            cellHeight + .5,
          ),
          paint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant _PixelDissolvePainter oldDelegate) =>
      oldDelegate.progress != progress ||
      oldDelegate.columns != columns ||
      oldDelegate.color != color;
}

class _AnimatedEntranceState extends State<AnimatedEntrance>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: widget.duration,
  );
  late final Animation<double> _opacity = CurvedAnimation(
    parent: _controller,
    curve: Curves.easeOutCubic,
  );
  late final Animation<Offset> _slide = Tween<Offset>(
    begin: widget.offset,
    end: Offset.zero,
  ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));

  @override
  void initState() {
    super.initState();
    if (widget.delay == Duration.zero) {
      _controller.forward();
    } else {
      Future<void>.delayed(widget.delay, () {
        if (mounted) _controller.forward();
      });
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) _controller.value = 1;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => FadeTransition(
    opacity: _opacity,
    child: SlideTransition(position: _slide, child: widget.child),
  );
}

class AnimatedPressButton extends StatefulWidget {
  const AnimatedPressButton({
    required this.onPressed,
    required this.child,
    this.expand = false,
    super.key,
  });

  final VoidCallback? onPressed;
  final Widget child;
  final bool expand;

  @override
  State<AnimatedPressButton> createState() => _AnimatedPressButtonState();
}

class _AnimatedPressButtonState extends State<AnimatedPressButton> {
  bool _pressed = false;
  @override
  Widget build(BuildContext context) => AnimatedScale(
    scale: _pressed ? .975 : 1,
    duration: const Duration(milliseconds: 120),
    child: SizedBox(
      width: widget.expand ? double.infinity : null,
      child: GestureDetector(
        onTap: widget.onPressed,
        onTapDown: widget.onPressed == null
            ? null
            : (_) => setState(() => _pressed = true),
        onTapCancel: () => setState(() => _pressed = false),
        onTapUp: widget.onPressed == null
            ? null
            : (_) => setState(() => _pressed = false),
        child: widget.child,
      ),
    ),
  );
}

class HoverLiftCard extends StatefulWidget {
  const HoverLiftCard({required this.child, super.key});
  final Widget child;

  @override
  State<HoverLiftCard> createState() => _HoverLiftCardState();
}

class _HoverLiftCardState extends State<HoverLiftCard> {
  bool _hovering = false;
  @override
  Widget build(BuildContext context) => MouseRegion(
    onEnter: (_) => setState(() => _hovering = true),
    onExit: (_) => setState(() => _hovering = false),
    child: Transform.translate(
      offset: Offset(0, _hovering ? -5 : 0),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          boxShadow: [
            BoxShadow(
              color: ShramashaktiColors.aqua.withValues(
                alpha: _hovering ? .17 : .06,
              ),
              blurRadius: _hovering ? 28 : 15,
              spreadRadius: 1,
            ),
          ],
        ),
        child: widget.child,
      ),
    ),
  );
}

class FloatingAnimation extends StatefulWidget {
  const FloatingAnimation({required this.child, super.key});
  final Widget child;

  @override
  State<FloatingAnimation> createState() => _FloatingAnimationState();
}

class _FloatingAnimationState extends State<FloatingAnimation>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 3600),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.stop();
    } else if (!_controller.isAnimating) {
      _controller.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _controller,
    child: widget.child,
    builder: (context, child) => Transform.translate(
      offset: Offset(0, -8 * Curves.easeInOut.transform(_controller.value)),
      child: child,
    ),
  );
}

Route<T> fadeSlideRoute<T>(Widget page) => PageRouteBuilder<T>(
  pageBuilder: (context, animation, secondaryAnimation) => page,
  transitionDuration: const Duration(milliseconds: 320),
  reverseTransitionDuration: const Duration(milliseconds: 260),
  transitionsBuilder: (context, animation, secondaryAnimation, child) {
    final curve = CurvedAnimation(
      parent: animation,
      curve: Curves.easeOutCubic,
    );
    return FadeTransition(
      opacity: curve,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, .025),
          end: Offset.zero,
        ).animate(curve),
        child: child,
      ),
    );
  },
);

class AquaBackdrop extends StatefulWidget {
  const AquaBackdrop({required this.child, super.key});
  final Widget child;

  @override
  State<AquaBackdrop> createState() => _AquaBackdropState();
}

class _AquaBackdropState extends State<AquaBackdrop>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 12),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.stop();
    } else if (!_controller.isAnimating) {
      _controller.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _controller,
    builder: (context, _) {
      final drift = MediaQuery.disableAnimationsOf(context)
          ? 0.0
          : 18 * Curves.easeInOut.transform(_controller.value);
      return Stack(
        fit: StackFit.expand,
        children: [
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF0B4A48),
                  Color(0xFF073B3A),
                  Color(0xFF052C2D),
                ],
              ),
            ),
          ),
          Positioned(
            top: -140 + drift,
            right: -80 - drift,
            child: const _GlowOrb(size: 360, opacity: .11),
          ),
          Positioned(
            bottom: -200 - drift,
            left: -120 + drift,
            child: const _GlowOrb(size: 400, opacity: .08),
          ),
          widget.child,
        ],
      );
    },
  );
}

class _GlowOrb extends StatelessWidget {
  const _GlowOrb({required this.size, required this.opacity});
  final double size;
  final double opacity;
  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      gradient: RadialGradient(
        colors: [
          ShramashaktiColors.aqua.withValues(alpha: opacity),
          Colors.transparent,
        ],
      ),
    ),
  );
}
