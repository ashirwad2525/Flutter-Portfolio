import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../data/constants.dart';
import '../widgets/nav.dart';
import '../widgets/widgets.dart';
import '../sections/hero_section.dart';
import '../sections/skills_section.dart';
import '../sections/projects_section.dart';
import '../sections/contact_section.dart';

class PortfolioPage extends StatefulWidget {
  const PortfolioPage({super.key});

  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {
  final _scrollCtrl = ScrollController();

  final _skillsKey  = GlobalKey();
  final _workKey    = GlobalKey();
  final _contactKey = GlobalKey();

  void _scrollTo(String section) {
    GlobalKey? key;
    switch (section) {
      case 'skills':  key = _skillsKey;  break;
      case 'work':    key = _workKey;    break;
      case 'contact': key = _contactKey; break;
    }
    if (key?.currentContext == null) return;
    Scrollable.ensureVisible(
      key!.currentContext!,
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _scrollCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AKColors.bg,
      appBar: AKNav(onNav: _scrollTo),
      body: SingleChildScrollView(
        controller: _scrollCtrl,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Hero
            const HeroSection(),

            // Marquee
            MarqueeBar(items: marqueeItems),

            // Skills
            KeyedSubtree(
              key: _skillsKey,
              child: const SkillsSection(),
            ),

            // Projects
            KeyedSubtree(
              key: _workKey,
              child: const ProjectsSection(),
            ),

            // Contact
            KeyedSubtree(
              key: _contactKey,
              child: const ContactSection(),
            ),

            // Footer
            _Footer(),
          ],
        ),
      ),
    );
  }
}

class _Footer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < AKBreak.mobile;
    final px = isMobile ? 20.0 : 48.0;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: px, vertical: 20),
      child: isMobile
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [_left(), const SizedBox(height: 6), _right()],
            )
          : Row(children: [_left(), const Spacer(), _right()]),
    );
  }

  Widget _left() => Text(
        'Ashirwad Kathavate — Mumbai, India',
        style: GoogleFonts.spaceMono(
            fontSize: 10, color: AKColors.dim, letterSpacing: 0.6),
      );

  Widget _right() => Text(
        'Flutter · Full-Stack · AI · 2026',
        style: GoogleFonts.spaceMono(
            fontSize: 10, color: AKColors.dim, letterSpacing: 0.6),
      );
}
