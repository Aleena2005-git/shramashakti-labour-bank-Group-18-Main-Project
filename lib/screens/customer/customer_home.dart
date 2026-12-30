import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../theme/shramashakti_theme.dart';
import '../../widgets/animations/motion_widgets.dart';
import '../../widgets/illustrations/construction_team_illustration.dart';
import '../../widgets/role_overview.dart';
import 'customer_login.dart';

class CustomerHome extends StatefulWidget {
  const CustomerHome({super.key});

  @override
  State<CustomerHome> createState() => _CustomerHomeState();
}

class _CustomerHomeState extends State<CustomerHome> {
  late final User? _user = FirebaseAuth.instance.currentUser;
  late final Future<DocumentSnapshot<Map<String, dynamic>>>? _profile =
      _user == null
      ? null
      : FirebaseFirestore.instance.collection('users').doc(_user.uid).get();

  Future<void> _signOut() async {
    await FirebaseAuth.instance.signOut();
    if (!mounted) return;
    Navigator.of(
      context,
    ).pushAndRemoveUntil(fadeSlideRoute(const CustomerLogin()), (_) => false);
  }

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 900;
    return Scaffold(
      backgroundColor: ShramashaktiColors.deep,
      body: AquaBackdrop(
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1200),
              child: CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: _DashboardHeader(onSignOut: _signOut),
                  ),
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(
                        wide ? 44 : 20,
                        20,
                        wide ? 44 : 20,
                        45,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _WelcomePanel(user: _user, profile: _profile),
                          const SizedBox(height: 28),
                          ScrollPixelReveal(
                            child: ConstructionTeamIllustration(
                              height: wide ? 300 : 225,
                            ),
                          ),
                          const SizedBox(height: 26),
                          const ScrollReveal(child: _DashboardIntro()),
                          const SizedBox(height: 26),
                          const ScrollReveal(
                            child: Text(
                              'Who Shramashakti is for',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          const ScrollReveal(child: RoleOverview()),
                          const SizedBox(height: 30),
                          const ScrollReveal(child: _CustomerSteps()),
                          const SizedBox(height: 30),
                          const ScrollReveal(
                            child: Text(
                              'Your customer space',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                          const SizedBox(height: 14),
                          const ScrollReveal(child: _PlaceholderGrid()),
                          const SizedBox(height: 23),
                          const _ComingSoonNote(),
                        ],
                      ),
                    ),
                  ),
                  const SliverToBoxAdapter(child: _DashboardFooter()),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _DashboardHeader extends StatelessWidget {
  const _DashboardHeader({required this.onSignOut});
  final VoidCallback onSignOut;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(20, 13, 20, 5),
    child: Row(
      children: [
        const _BrandMark(),
        const Spacer(),
        PopupMenuButton<String>(
          tooltip: 'Profile menu',
          onSelected: (value) {
            if (value == 'logout') onSignOut();
          },
          itemBuilder: (_) => const [
            PopupMenuItem(
              value: 'logout',
              child: Row(
                children: [
                  Icon(Icons.logout_rounded),
                  SizedBox(width: 12),
                  Text('Log out'),
                ],
              ),
            ),
          ],
          child: Container(
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: ShramashaktiColors.aqua.withValues(alpha: .6),
              ),
              boxShadow: [
                BoxShadow(
                  color: ShramashaktiColors.aqua.withValues(alpha: .15),
                  blurRadius: 14,
                ),
              ],
            ),
            child: const CircleAvatar(
              radius: 20,
              backgroundColor: ShramashaktiColors.teal,
              child: Icon(
                Icons.person_outline_rounded,
                color: ShramashaktiColors.aqua,
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

class _BrandMark extends StatelessWidget {
  const _BrandMark();
  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Container(
        width: 39,
        height: 39,
        decoration: BoxDecoration(
          color: ShramashaktiColors.aqua.withValues(alpha: .12),
          borderRadius: BorderRadius.circular(13),
          border: Border.all(
            color: ShramashaktiColors.aqua.withValues(alpha: .34),
          ),
        ),
        child: const Icon(
          Icons.handshake_rounded,
          color: ShramashaktiColors.aqua,
          size: 23,
        ),
      ),
      const SizedBox(width: 10),
      const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'SHRAMASHAKTI',
            style: TextStyle(
              color: Colors.white,
              fontSize: 13,
              fontWeight: FontWeight.w900,
              letterSpacing: 1.2,
            ),
          ),
          Text(
            'CUSTOMER DASHBOARD',
            style: TextStyle(
              color: ShramashaktiColors.muted,
              fontSize: 8,
              letterSpacing: 1.4,
            ),
          ),
        ],
      ),
    ],
  );
}

class _WelcomePanel extends StatelessWidget {
  const _WelcomePanel({required this.user, required this.profile});
  final User? user;
  final Future<DocumentSnapshot<Map<String, dynamic>>>? profile;
  @override
  Widget build(
    BuildContext context,
  ) => FutureBuilder<DocumentSnapshot<Map<String, dynamic>>>(
    future: profile,
    builder: (context, snapshot) {
      final profileName = snapshot.data?.data()?['name'] as String?;
      final name = profileName?.trim().isNotEmpty == true
          ? profileName!.trim().split(RegExp(r'\s+')).first
          : user?.displayName?.trim().split(RegExp(r'\s+')).first ?? 'there';
      final initials = name.isEmpty ? 'S' : name.substring(0, 1).toUpperCase();
      return Container(
        width: double.infinity,
        padding: EdgeInsets.all(
          MediaQuery.sizeOf(context).width >= 700 ? 30 : 21,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(26),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF0C5C57), Color(0xFF073B3A), Color(0xFF082F31)],
          ),
          border: Border.all(
            color: ShramashaktiColors.aqua.withValues(alpha: .24),
          ),
          boxShadow: [
            BoxShadow(
              color: ShramashaktiColors.aqua.withValues(alpha: .09),
              blurRadius: 30,
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const AnimatedEntrance(
                    child: Text(
                      'YOUR JOURNEY STARTS HERE',
                      style: TextStyle(
                        color: ShramashaktiColors.aqua,
                        fontSize: 10,
                        letterSpacing: 2,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  AnimatedEntrance(
                    delay: const Duration(milliseconds: 100),
                    child: Text(
                      'Welcome, $name',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: MediaQuery.sizeOf(context).width >= 700
                            ? 34
                            : 26,
                        fontWeight: FontWeight.w900,
                        letterSpacing: -.6,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const AnimatedEntrance(
                    delay: Duration(milliseconds: 170),
                    child: Text(
                      'Good work begins with a strong connection. We’re glad you’re here.',
                      style: TextStyle(
                        color: ShramashaktiColors.softAqua,
                        height: 1.5,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            AnimatedEntrance(
              delay: const Duration(milliseconds: 150),
              offset: const Offset(0, 0),
              child: Container(
                width: 62,
                height: 62,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: ShramashaktiColors.aqua.withValues(alpha: .15),
                  border: Border.all(
                    color: ShramashaktiColors.aqua.withValues(alpha: .5),
                    width: 1.5,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: ShramashaktiColors.aqua.withValues(alpha: .14),
                      blurRadius: 22,
                    ),
                  ],
                ),
                child: Center(
                  child: Text(
                    initials,
                    style: const TextStyle(
                      color: ShramashaktiColors.aqua,
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    },
  );
}

class _DashboardIntro extends StatelessWidget {
  const _DashboardIntro();
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(19),
    decoration: BoxDecoration(
      color: ShramashaktiColors.white.withValues(alpha: .045),
      borderRadius: BorderRadius.circular(19),
      border: Border.all(
        color: ShramashaktiColors.white.withValues(alpha: .09),
      ),
    ),
    child: const Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          Icons.lightbulb_outline_rounded,
          color: ShramashaktiColors.aqua,
          size: 23,
        ),
        SizedBox(width: 13),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'About Shramashakti',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                ),
              ),
              SizedBox(height: 6),
              Text(
                'A smart digital labour bank designed to connect customers with skilled workers, creating a more accessible and respectful way to find local services.',
                style: TextStyle(
                  color: ShramashaktiColors.muted,
                  height: 1.55,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

class _CustomerSteps extends StatelessWidget {
  const _CustomerSteps();

  static const _steps = [
    (
      '01',
      Icons.person_add_alt_1_rounded,
      'Create your profile',
      'Your customer account is ready to use.',
    ),
    (
      '02',
      Icons.search_rounded,
      'Discover local skills',
      'Worker discovery tools are planned for a future update.',
    ),
    (
      '03',
      Icons.handshake_outlined,
      'Make a connection',
      'Service requests and connections will be added later.',
    ),
  ];

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      const Text(
        'How customers will use Shramashakti',
        style: TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.w800,
        ),
      ),
      const SizedBox(height: 8),
      const Text(
        'A simple path from sharing what you need to finding the right skills.',
        style: TextStyle(color: ShramashaktiColors.muted, height: 1.5),
      ),
      const SizedBox(height: 16),
      LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth >= 980
              ? 290.0
              : constraints.maxWidth >= 650
              ? (constraints.maxWidth - 14) / 2
              : constraints.maxWidth;
          return Wrap(
            spacing: 14,
            runSpacing: 14,
            children: [
              for (final step in _steps)
                HoverLiftCard(
                  child: Container(
                    width: width,
                    padding: const EdgeInsets.all(17),
                    decoration: BoxDecoration(
                      color: ShramashaktiColors.white.withValues(alpha: .045),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: ShramashaktiColors.aqua.withValues(alpha: .14),
                      ),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 42,
                          height: 42,
                          decoration: BoxDecoration(
                            color: ShramashaktiColors.aqua.withValues(
                              alpha: .12,
                            ),
                            borderRadius: BorderRadius.circular(13),
                          ),
                          child: Icon(step.$2, color: ShramashaktiColors.aqua),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                step.$1,
                                style: const TextStyle(
                                  color: ShramashaktiColors.aqua,
                                  fontSize: 9,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 1,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                step.$3,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                step.$4,
                                style: const TextStyle(
                                  color: ShramashaktiColors.muted,
                                  height: 1.45,
                                  fontSize: 11,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    ],
  );
}

class _PlaceholderGrid extends StatelessWidget {
  const _PlaceholderGrid();
  static const _features = [
    (
      Icons.handyman_outlined,
      'Find workers',
      'Discover skilled people for the work you need.',
      'COMING SOON',
    ),
    (
      Icons.event_note_outlined,
      'My bookings',
      'Keep track of the services you request.',
      'COMING SOON',
    ),
    (
      Icons.support_agent_rounded,
      'Support',
      'Get help and learn more about Shramashakti.',
      'COMING SOON',
    ),
  ];
  @override
  Widget build(BuildContext context) {
    final count = MediaQuery.sizeOf(context).width >= 940
        ? 3
        : MediaQuery.sizeOf(context).width >= 620
        ? 2
        : 1;
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: _features.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: count,
        crossAxisSpacing: 14,
        mainAxisSpacing: 14,
        mainAxisExtent: 190,
      ),
      itemBuilder: (context, index) => AnimatedEntrance(
        delay: Duration(milliseconds: 350 + index * 100),
        child: HoverLiftCard(
          child: _PlaceholderCard(feature: _features[index]),
        ),
      ),
    );
  }
}

class _PlaceholderCard extends StatelessWidget {
  const _PlaceholderCard({required this.feature});
  final (IconData, String, String, String) feature;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      color: const Color(0xFF0B4543).withValues(alpha: .84),
      borderRadius: BorderRadius.circular(22),
      border: Border.all(color: ShramashaktiColors.aqua.withValues(alpha: .17)),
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
                color: ShramashaktiColors.aqua.withValues(alpha: .12),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(feature.$1, color: ShramashaktiColors.aqua),
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
              decoration: BoxDecoration(
                color: ShramashaktiColors.aqua.withValues(alpha: .09),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                feature.$4,
                style: const TextStyle(
                  color: ShramashaktiColors.aqua,
                  fontSize: 8,
                  letterSpacing: .7,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ],
        ),
        const Spacer(),
        Text(
          feature.$2,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w800,
            fontSize: 16,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          feature.$3,
          style: const TextStyle(
            color: ShramashaktiColors.muted,
            fontSize: 11,
            height: 1.4,
          ),
        ),
      ],
    ),
  );
}

class _ComingSoonNote extends StatelessWidget {
  const _ComingSoonNote();
  @override
  Widget build(BuildContext context) => Center(
    child: Wrap(
      alignment: WrapAlignment.center,
      spacing: 7,
      children: const [
        Icon(
          Icons.auto_awesome_rounded,
          size: 15,
          color: ShramashaktiColors.aqua,
        ),
        Text(
          'More customer tools are on the way.',
          style: TextStyle(color: ShramashaktiColors.muted, fontSize: 12),
        ),
      ],
    ),
  );
}

class _DashboardFooter extends StatelessWidget {
  const _DashboardFooter();
  @override
  Widget build(BuildContext context) => const Padding(
    padding: EdgeInsets.fromLTRB(20, 3, 20, 22),
    child: Center(
      child: Text(
        'Shramashakti  ·  Work with dignity',
        style: TextStyle(color: ShramashaktiColors.muted, fontSize: 10),
      ),
    ),
  );
}
