import 'package:flutter/material.dart';

import '../../theme/shramashakti_theme.dart';
import '../../widgets/animations/motion_widgets.dart';
import '../../widgets/illustrations/happy_customer_illustration.dart';
import '../../widgets/role_overview.dart';

final GlobalKey _aboutKey = GlobalKey();
final GlobalKey _stepsKey = GlobalKey();

class LandingPage extends StatelessWidget {
  const LandingPage({this.onLogin, this.onRegister, super.key});
  final VoidCallback? onLogin;
  final VoidCallback? onRegister;

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 900;
    return Scaffold(
      backgroundColor: ShramashaktiColors.deep,
      body: AquaBackdrop(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: AnimatedEntrance(
                offset: const Offset(0, -.08),
                child: _LandingNav(
                  wide: wide,
                  onLogin: onLogin,
                  onRegister: onRegister,
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: wide ? 64 : 22),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1240),
                  child: _Hero(
                    wide: wide,
                    onRegister: onRegister,
                    onLogin: onLogin,
                  ),
                ),
              ),
            ),
            SliverToBoxAdapter(
              key: _aboutKey,
              child: ScrollReveal(
                child: _LandingSection(
                  title: 'A labour bank built around people',
                  subtitle: 'Shramashakti brings local skills and local needs together. We are creating a simpler way for customers and skilled workers to connect with confidence and dignity.',
                  icon: Icons.diversity_3_rounded,
                  number: '01',
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: ScrollReveal(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(
                    wide ? 64 : 22,
                    48,
                    wide ? 64 : 22,
                    54,
                  ),
                  child: const RoleOverview(),
                ),
              ),
            ),
            SliverToBoxAdapter(
              key: _stepsKey,
              child: const ScrollReveal(child: _StepsSection()),
            ),
            const SliverToBoxAdapter(
              child: ScrollReveal(child: _FeatureSection()),
            ),
            SliverToBoxAdapter(
              child: ScrollReveal(
                child: _ClosingCallout(
                  onRegister: onRegister,
                  onLogin: onLogin,
                ),
              ),
            ),
            const SliverToBoxAdapter(child: _LandingFooter()),
          ],
        ),
      ),
    );
  }
}

class _LandingNav extends StatelessWidget {
  const _LandingNav({required this.wide, this.onLogin, this.onRegister});
  final bool wide;
  final VoidCallback? onLogin;
  final VoidCallback? onRegister;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.fromLTRB(wide ? 64 : 20, 18, wide ? 64 : 20, 12),
    child: Row(
      children: [
        _BrandMark(compact: !wide),
        const Spacer(),
        if (wide) ...[
          TextButton(
            onPressed: () => _scrollTo(_aboutKey),
            child: const Text('About'),
          ),
          TextButton(
            onPressed: () => _scrollTo(_stepsKey),
            child: const Text('How it works'),
          ),
          const SizedBox(width: 8),
        ],
        if (wide)
          TextButton(onPressed: onLogin, child: const Text('Log in'))
        else
          IconButton(
            tooltip: 'Log in',
            onPressed: onLogin,
            icon: const Icon(Icons.login_rounded),
          ),
        if (wide) ...[
          const SizedBox(width: 8),
          _AquaButton(label: 'Join the network', onPressed: onRegister),
        ],
      ],
    ),
  );
}

class _BrandMark extends StatelessWidget {
  const _BrandMark({this.compact = false});
  final bool compact;
  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Container(
        width: compact ? 36 : 42,
        height: compact ? 36 : 42,
        decoration: BoxDecoration(
          color: ShramashaktiColors.aqua.withValues(alpha: .12),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: ShramashaktiColors.aqua.withValues(alpha: .38),
          ),
          boxShadow: [
            BoxShadow(
              color: ShramashaktiColors.aqua.withValues(alpha: .16),
              blurRadius: 18,
            ),
          ],
        ),
        child: const Icon(
          Icons.handshake_rounded,
          color: ShramashaktiColors.aqua,
          size: 24,
        ),
      ),
      const SizedBox(width: 11),
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'SHRAMASHAKTI',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              letterSpacing: 1.4,
              fontSize: compact ? 12 : 14,
            ),
          ),
          if (!compact) ...[
            SizedBox(height: 2),
            Text(
              'SMART DIGITAL LABOUR BANK',
              style: TextStyle(
                color: ShramashaktiColors.muted,
                letterSpacing: 1.5,
                fontSize: 8,
              ),
            ),
          ],
        ],
      ),
    ],
  );
}

class _Hero extends StatelessWidget {
  const _Hero({required this.wide, this.onRegister, this.onLogin});
  final bool wide;
  final VoidCallback? onRegister;
  final VoidCallback? onLogin;

  @override
  Widget build(BuildContext context) {
    final textBlock = Column(
      crossAxisAlignment: wide
          ? CrossAxisAlignment.start
          : CrossAxisAlignment.center,
      children: [
        AnimatedEntrance(
          delay: const Duration(milliseconds: 90),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 8),
            decoration: BoxDecoration(
              color: ShramashaktiColors.aqua.withValues(alpha: .1),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(
                color: ShramashaktiColors.aqua.withValues(alpha: .28),
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.auto_awesome_rounded,
                  size: 15,
                  color: ShramashaktiColors.aqua,
                ),
                SizedBox(width: 7),
                Flexible(
                  child: Text(
                    'A smarter labour bank for everyone',
                    style: TextStyle(
                      color: ShramashaktiColors.softAqua,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 22),
        AnimatedEntrance(
          delay: const Duration(milliseconds: 180),
          child: Text(
            'Where skills meet\nnew possibilities.',
            textAlign: wide ? TextAlign.left : TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: wide ? 59 : 42,
              height: 1.08,
              fontWeight: FontWeight.w900,
              letterSpacing: -1.8,
            ),
          ),
        ),
        const SizedBox(height: 18),
        AnimatedEntrance(
          delay: const Duration(milliseconds: 270),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Text(
              'Connecting skilled workers with customers who value good work. Local opportunity, built on trust and dignity.',
              textAlign: wide ? TextAlign.left : TextAlign.center,
              style: const TextStyle(
                color: ShramashaktiColors.muted,
                height: 1.7,
                fontSize: 15,
              ),
            ),
          ),
        ),
        const SizedBox(height: 26),
        AnimatedEntrance(
          delay: const Duration(milliseconds: 360),
          child: Wrap(
            alignment: wide ? WrapAlignment.start : WrapAlignment.center,
            spacing: 12,
            runSpacing: 12,
            children: [
              _AquaButton(
                label: 'Get started',
                icon: Icons.arrow_forward_rounded,
                onPressed: onRegister,
              ),
              OutlinedButton.icon(
                onPressed: onLogin,
                icon: const Icon(Icons.login_rounded, size: 18),
                label: const Text('Customer login'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.white,
                  side: BorderSide(color: Colors.white.withValues(alpha: .23)),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 17,
                    vertical: 15,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 19),
        AnimatedEntrance(
          delay: const Duration(milliseconds: 440),
          child: const Wrap(
            alignment: WrapAlignment.center,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 7,
            children: [
              Icon(
                Icons.verified_user_outlined,
                color: ShramashaktiColors.aqua,
                size: 17,
              ),
              Text(
                'A community grounded in trust',
                style: TextStyle(color: ShramashaktiColors.muted, fontSize: 12),
              ),
            ],
          ),
        ),
      ],
    );

    return Padding(
      padding: EdgeInsets.symmetric(vertical: wide ? 74 : 40),
      child: wide
          ? Row(
              children: [
                Expanded(flex: 11, child: textBlock),
                const SizedBox(width: 30),
                const Expanded(flex: 9, child: _HeroVisual()),
              ],
            )
          : Column(
              children: [
                textBlock,
                const SizedBox(height: 37),
                const SizedBox(height: 285, child: _HeroVisual()),
              ],
            ),
    );
  }
}

class _HeroVisual extends StatelessWidget {
  const _HeroVisual();
  @override
  Widget build(BuildContext context) => FloatingAnimation(
    child: Stack(
      clipBehavior: Clip.none,
      children: [
        ScrollPixelReveal(
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(25),
              border: Border.all(
                color: ShramashaktiColors.aqua.withValues(alpha: .35),
              ),
              boxShadow: [
                BoxShadow(
                  color: ShramashaktiColors.aqua.withValues(alpha: .14),
                  blurRadius: 40,
                ),
              ],
            ),
            child: const HappyCustomerIllustration(),
          ),
        ),
        Positioned(
          top: 28,
          left: 4,
          child: _FloatingTag(
            icon: Icons.handyman_rounded,
            title: 'Skilled hands',
            delay: const Duration(milliseconds: 530),
          ),
        ),
        Positioned(
          right: 0,
          top: 90,
          child: _FloatingTag(
            icon: Icons.location_on_rounded,
            title: 'Local work',
            delay: const Duration(milliseconds: 610),
          ),
        ),
        Positioned(
          bottom: 22,
          left: 13,
          child: _FloatingTag(
            icon: Icons.favorite_rounded,
            title: 'Shared growth',
            delay: const Duration(milliseconds: 690),
          ),
        ),
      ],
    ),
  );
}

class _FloatingTag extends StatelessWidget {
  const _FloatingTag({
    required this.icon,
    required this.title,
    required this.delay,
  });
  final IconData icon;
  final String title;
  final Duration delay;
  @override
  Widget build(BuildContext context) => AnimatedEntrance(
    delay: delay,
    offset: const Offset(0, .12),
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 11),
      decoration: BoxDecoration(
        color: const Color(0xFF0B4A48).withValues(alpha: .92),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: ShramashaktiColors.aqua.withValues(alpha: .26),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .17),
            blurRadius: 18,
            offset: const Offset(0, 7),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: ShramashaktiColors.aqua, size: 18),
          const SizedBox(width: 8),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w700,
              fontSize: 11,
            ),
          ),
        ],
      ),
    ),
  );
}

class _LandingSection extends StatelessWidget {
  const _LandingSection({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.number,
  });
  final String title;
  final String subtitle;
  final IconData icon;
  final String number;
  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 800;
    return Container(
      color: Colors.white.withValues(alpha: .035),
      padding: EdgeInsets.symmetric(horizontal: wide ? 72 : 24, vertical: 54),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1080),
          child: AnimatedEntrance(
            child: Row(
              children: [
                Container(
                  width: wide ? 86 : 58,
                  height: wide ? 86 : 58,
                  decoration: BoxDecoration(
                    color: ShramashaktiColors.aqua.withValues(alpha: .1),
                    borderRadius: BorderRadius.circular(23),
                    border: Border.all(
                      color: ShramashaktiColors.aqua.withValues(alpha: .22),
                    ),
                  ),
                  child: Icon(
                    icon,
                    color: ShramashaktiColors.aqua,
                    size: wide ? 38 : 27,
                  ),
                ),
                const SizedBox(width: 22),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'ABOUT  /  $number',
                        style: const TextStyle(
                          color: ShramashaktiColors.aqua,
                          letterSpacing: 2,
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 9),
                      Text(
                        title,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: wide ? 27 : 20,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        subtitle,
                        style: const TextStyle(
                          color: ShramashaktiColors.muted,
                          height: 1.65,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _StepsSection extends StatelessWidget {
  const _StepsSection();
  static const items = [
    (
      '01',
      Icons.person_add_alt_1_rounded,
      'Create an account',
      'Set up your customer profile and tell us a little about yourself.',
    ),
    (
      '02',
      Icons.connect_without_contact_rounded,
      'Make a connection',
      'Shramashakti is designed to bring customers and local skills together.',
    ),
    (
      '03',
      Icons.handshake_outlined,
      'Build with trust',
      'A community where meaningful work and dignity go hand in hand.',
    ),
  ];
  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 900;
    return Padding(
      padding: EdgeInsets.fromLTRB(wide ? 64 : 22, 58, wide ? 64 : 22, 58),
      child: Column(
        children: [
          const AnimatedEntrance(
            child: Column(
              children: [
                Text(
                  'HOW IT WORKS',
                  style: TextStyle(
                    color: ShramashaktiColors.aqua,
                    fontSize: 10,
                    letterSpacing: 2.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  'A better way to get started',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 27,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 27),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 16,
            runSpacing: 16,
            children: [
              for (var i = 0; i < items.length; i++)
                AnimatedEntrance(
                  delay: Duration(milliseconds: 90 * i),
                  child: _StepCard(
                    item: items[i],
                    width: MediaQuery.sizeOf(context).width >= 344
                        ? 300
                        : MediaQuery.sizeOf(context).width - 44,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StepCard extends StatelessWidget {
  const _StepCard({required this.item, required this.width});
  final (String, IconData, String, String) item;
  final double width;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: ShramashaktiColors.white.withValues(alpha: .045),
        borderRadius: BorderRadius.circular(21),
        border: Border.all(
          color: ShramashaktiColors.aqua.withValues(alpha: .12),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: ShramashaktiColors.aqua.withValues(alpha: .11),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Icon(item.$2, color: ShramashaktiColors.aqua),
              ),
              const Spacer(),
              Text(
                item.$1,
                style: TextStyle(
                  color: ShramashaktiColors.aqua.withValues(alpha: .7),
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Text(
            item.$3,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            item.$4,
            style: const TextStyle(
              color: ShramashaktiColors.muted,
              fontSize: 12,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}

class _FeatureSection extends StatelessWidget {
  const _FeatureSection();
  static const features = [
    (
      Icons.place_outlined,
      'Local connections',
      'Keep opportunity connected to the communities where people live.',
    ),
    (
      Icons.workspace_premium_outlined,
      'Skills with value',
      'Recognize the experience, care and craft behind every trade.',
    ),
    (
      Icons.shield_outlined,
      'Trust by design',
      'A clear, respectful place to begin a working relationship.',
    ),
  ];
  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 900;
    return Container(
      color: const Color(0xFF042728).withValues(alpha: .74),
      padding: EdgeInsets.symmetric(horizontal: wide ? 64 : 22, vertical: 55),
      child: Column(
        children: [
          const Text(
            'BUILT FOR THE WAY WE WORK',
            style: TextStyle(
              color: ShramashaktiColors.aqua,
              fontSize: 10,
              letterSpacing: 2.4,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'A community powered by skill',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 26,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 26),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 15,
            runSpacing: 15,
            children: [
              for (var i = 0; i < features.length; i++)
                AnimatedEntrance(
                  delay: Duration(milliseconds: i * 100),
                  child: HoverLiftCard(
                    child: _FeatureCard(
                      feature: features[i],
                      width: MediaQuery.sizeOf(context).width >= 344
                          ? 300
                          : MediaQuery.sizeOf(context).width - 44,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  const _FeatureCard({required this.feature, required this.width});
  final (IconData, String, String) feature;
  final double width;
  @override
  Widget build(BuildContext context) => Container(
    width: width,
    padding: const EdgeInsets.all(21),
    decoration: BoxDecoration(
      color: const Color(0xFF0B4543),
      borderRadius: BorderRadius.circular(21),
      border: Border.all(color: ShramashaktiColors.aqua.withValues(alpha: .18)),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(feature.$1, color: ShramashaktiColors.aqua, size: 28),
        const SizedBox(height: 15),
        Text(
          feature.$2,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 7),
        Text(
          feature.$3,
          style: const TextStyle(
            color: ShramashaktiColors.muted,
            fontSize: 12,
            height: 1.5,
          ),
        ),
      ],
    ),
  );
}

class _ClosingCallout extends StatelessWidget {
  const _ClosingCallout({this.onRegister, this.onLogin});
  final VoidCallback? onRegister;
  final VoidCallback? onLogin;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(22),
    child: Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 37),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        gradient: LinearGradient(
          colors: [
            ShramashaktiColors.aqua.withValues(alpha: .16),
            ShramashaktiColors.teal.withValues(alpha: .5),
          ],
        ),
        border: Border.all(
          color: ShramashaktiColors.aqua.withValues(alpha: .23),
        ),
      ),
      child: Column(
        children: [
          const Text(
            'Let’s build stronger communities.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 25,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 9),
          const Text(
            'Start with Shramashakti today.',
            textAlign: TextAlign.center,
            style: TextStyle(color: ShramashaktiColors.muted),
          ),
          const SizedBox(height: 20),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 11,
            runSpacing: 10,
            children: [
              _AquaButton(label: 'Create your account', onPressed: onRegister),
              TextButton(
                onPressed: onLogin,
                child: const Text('I already have an account'),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}

class _LandingFooter extends StatelessWidget {
  const _LandingFooter();
  @override
  Widget build(BuildContext context) => const Padding(
    padding: EdgeInsets.fromLTRB(20, 10, 20, 28),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.handshake_rounded, color: ShramashaktiColors.aqua, size: 17),
        SizedBox(width: 8),
        Text(
          'Shramashakti  ·  Work with dignity',
          style: TextStyle(color: ShramashaktiColors.muted, fontSize: 11),
        ),
      ],
    ),
  );
}

class _AquaButton extends StatelessWidget {
  const _AquaButton({required this.label, this.icon, this.onPressed});
  final String label;
  final IconData? icon;
  final VoidCallback? onPressed;
  @override
  Widget build(BuildContext context) => AnimatedPressButton(
    onPressed: onPressed,
    child: FilledButton.icon(
      onPressed: onPressed,
      icon: icon == null ? const SizedBox.shrink() : Icon(icon, size: 18),
      label: Text(label),
      style: FilledButton.styleFrom(
        backgroundColor: ShramashaktiColors.aqua,
        foregroundColor: ShramashaktiColors.deep,
        padding: const EdgeInsets.symmetric(horizontal: 19, vertical: 15),
        textStyle: const TextStyle(fontWeight: FontWeight.w800),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    ),
  );
}

void _scrollTo(GlobalKey key) {
  final target = key.currentContext;
  if (target != null) {
    Scrollable.ensureVisible(
      target,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOutCubic,
    );
  }
}
