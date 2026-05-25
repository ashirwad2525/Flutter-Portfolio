import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../data/constants.dart';
import '../widgets/widgets.dart';
import '../screens/project_detail_page.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < AKBreak.mobile;
    final px = isMobile ? 20.0 : 48.0;

    return Container(
      padding: EdgeInsets.fromLTRB(px, 80, px, 80),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AKColors.line)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              RichText(
                text: TextSpan(children: [
                  TextSpan(
                    text: 'Selected\n',
                    style: GoogleFonts.sora(
                      fontSize: isMobile ? 36 : 56,
                      fontWeight: FontWeight.w800,
                      color: AKColors.fg,
                      height: 0.95,
                      letterSpacing: -1.5,
                    ),
                  ),
                  TextSpan(
                    text: 'Work',
                    style: GoogleFonts.sora(
                      fontSize: isMobile ? 36 : 56,
                      fontWeight: FontWeight.w800,
                      color: AKColors.accent,
                      height: 0.95,
                      letterSpacing: -1.5,
                    ),
                  ),
                ]),
              ),
              const Spacer(),
              Text(
                '08 projects\n2024 — 2026',
                textAlign: TextAlign.right,
                style: GoogleFonts.spaceMono(
                    fontSize: 10, color: AKColors.dim, height: 1.8),
              ),
            ],
          )
              .animate()
              .fadeIn(duration: 500.ms)
              .slideY(begin: 0.2, end: 0),
          const SizedBox(height: 48),

          _FeaturedCard(project: featuredProject, isMobile: isMobile)
              .animate()
              .fadeIn(duration: 600.ms, delay: 150.ms)
              .slideY(begin: 0.15, end: 0),

          const SizedBox(height: 1),

          ..._buildGridRows(gridProjects, isMobile),
        ],
      ),
    );
  }

  List<Widget> _buildGridRows(List<ProjectData> projects, bool isMobile) {
    final rows = <Widget>[];
    for (int i = 0; i < projects.length; i += 2) {
      final pair = projects.sublist(i, (i + 2).clamp(0, projects.length));
      rows.add(
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: AKColors.line),
          ),
          margin: const EdgeInsets.only(top: 1),
          child: isMobile
              ? Column(
            children: pair.asMap().entries.map((e) {
              return _GridCard(
                project: e.value,
                showBorder: e.key < pair.length - 1,
                isMobile: true,
              );
            }).toList(),
          )
              : Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: pair.asMap().entries.map((e) {
              return Expanded(
                child: _GridCard(
                  project: e.value,
                  showBorder: e.key < pair.length - 1,
                  isMobile: false,
                ),
              );
            }).toList(),
          ),
        )
            .animate()
            .fadeIn(duration: 600.ms, delay: (250 + i * 80).ms)
            .slideY(begin: 0.1, end: 0),
      );
    }
    return rows;
  }
}

// ── Hover phone widget (for featured row) ─────────────────────────────────────
class _HoverPhone extends StatefulWidget {
  final String label;
  final String? assetImage;
  final double rightPad;
  const _HoverPhone({
    required this.label,
    required this.assetImage,
    required this.rightPad,
  });

  @override
  State<_HoverPhone> createState() => _HoverPhoneState();
}

class _HoverPhoneState extends State<_HoverPhone> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final targetWidth = _hover ? 250.0 : 200.0;
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
        width: targetWidth,
        margin: EdgeInsets.only(
          right: widget.rightPad,
          bottom: _hover ? 16 : 0,
          top: _hover ? 0 : 16,
        ),
        child: PhoneMockup(
          label: widget.label,
          assetImage: widget.assetImage,
          large: false,
        ),
      ),
    );
  }
}

// ── Featured project card ─────────────────────────────────────────────────────
class _FeaturedCard extends StatefulWidget {
  final ProjectData project;
  final bool isMobile;
  const _FeaturedCard({required this.project, required this.isMobile});

  @override
  State<_FeaturedCard> createState() => _FeaturedCardState();
}

class _FeaturedCardState extends State<_FeaturedCard> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        decoration: BoxDecoration(
          border: Border.all(
            color: _hover ? const Color(0xFF333333) : AKColors.line,
          ),
        ),
        child: Column(
          children: [
            widget.isMobile
                ? Column(children: [
              _InfoPane(widget.project, _hover),
              const AKDivider(),
              _FeaturesPane(widget.project),
            ])
                : IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(child: _InfoPane(widget.project, _hover)),
                  const VerticalDivider(color: AKColors.line, width: 1),
                  Expanded(child: _FeaturesPane(widget.project)),
                ],
              ),
            ),
            const AKDivider(),
            _PhonesRow(project: widget.project, isMobile: widget.isMobile),
          ],
        ),
      ),
    );
  }
}

class _InfoPane extends StatelessWidget {
  final ProjectData project;
  final bool hover;
  const _InfoPane(this.project, this.hover);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(project.index,
                  style: GoogleFonts.spaceMono(
                      fontSize: 11, color: AKColors.dim)),
              Text(project.category,
                  style: GoogleFonts.spaceMono(
                      fontSize: 11, color: AKColors.dim)),
            ],
          ),
          const SizedBox(height: 32),
          Text(
            project.title,
            style: GoogleFonts.sora(
              fontSize: 44,
              fontWeight: FontWeight.w800,
              color: AKColors.fg,
              height: 1,
              letterSpacing: -1,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            project.description,
            style: GoogleFonts.sora(
              fontSize: 13,
              color: const Color(0xFF777777),
              height: 1.8,
              fontWeight: FontWeight.w300,
            ),
          ),
          const SizedBox(height: 28),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: project.stack
                .map((t) => AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 250),
              style: GoogleFonts.spaceMono(
                fontSize: 10,
                color: hover
                    ? const Color(0xFF999999)
                    : const Color(0xFF666666),
                letterSpacing: 0.4,
              ),
              child: Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: hover
                        ? const Color(0xFF333333)
                        : const Color(0xFF2A2A2A),
                  ),
                ),
                child: Text(t),
              ),
            ))
                .toList(),
          ),
        ],
      ),
    );
  }
}

class _FeaturesPane extends StatelessWidget {
  final ProjectData project;
  const _FeaturesPane(this.project);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'HIGHLIGHTS',
            style: GoogleFonts.spaceMono(
                fontSize: 10, color: AKColors.dim, letterSpacing: 1.5),
          ),
          const SizedBox(height: 16),
          ...project.highlights.asMap().entries.map((e) {
            final isLast = e.key == project.highlights.length - 1;
            return Container(
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                border: isLast
                    ? null
                    : const Border(
                    bottom: BorderSide(color: AKColors.line)),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: const EdgeInsets.only(top: 5),
                    width: 4,
                    height: 4,
                    decoration: const BoxDecoration(
                      color: AKColors.accent,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      e.value,
                      style: GoogleFonts.sora(
                        fontSize: 13,
                        color: const Color(0xFF666666),
                        height: 1.5,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
          const Spacer(),
          const SizedBox(height: 24),
          Row(
            children: [
              Text(
                'View project',
                style: GoogleFonts.spaceMono(
                    fontSize: 11,
                    color: AKColors.accent,
                    letterSpacing: 0.8),
              ),
              const SizedBox(width: 8),
              const Text('→',
                  style: TextStyle(color: AKColors.accent, fontSize: 14)),
            ],
          ),
        ],
      ),
    );
  }
}

class _PhonesRow extends StatelessWidget {
  final ProjectData project;
  final bool isMobile;
  const _PhonesRow({required this.project, required this.isMobile});

  @override
  Widget build(BuildContext context) {
    final screens = [
      ('Home',
      project.assetImages.isNotEmpty ? project.assetImages[0] : null),
      ('Event Detail',
      project.assetImages.length > 1 ? project.assetImages[1] : null),
      ('Profile',
      project.assetImages.length > 2 ? project.assetImages[2] : null),
      ('Plans',
      project.assetImages.length > 3 ? project.assetImages[3] : null),
    ];

    return Container(
      color: const Color(0xFF0A0A0A),
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 16 : 40,
        vertical: 40,
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: screens.asMap().entries.map((e) {
            return _HoverPhone(
              label: e.value.$1,
              assetImage: e.value.$2,
              rightPad: e.key < screens.length - 1 ? 20 : 0,
            );
          }).toList(),
        ),
      ),
    );
  }
}

// ── 2-col grid card ───────────────────────────────────────────────────────────
class _GridCard extends StatefulWidget {
  final ProjectData project;
  final bool showBorder, isMobile;
  const _GridCard({
    required this.project,
    required this.showBorder,
    required this.isMobile,
  });

  @override
  State<_GridCard> createState() => _GridCardState();
}

class _GridCardState extends State<_GridCard> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: _hover
              ? const Color(0xFF0F0F0F)
              : const Color(0x000F0F0F),
          border: widget.isMobile
              ? Border(
            bottom: widget.showBorder
                ? const BorderSide(color: AKColors.line)
                : BorderSide.none,
          )
              : Border(
            right: widget.showBorder
                ? const BorderSide(color: AKColors.line)
                : BorderSide.none,
          ),
        ),
        padding: const EdgeInsets.all(32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              widget.project.index,
              style: GoogleFonts.spaceMono(
                fontSize: 10,
                color: AKColors.dim,
              ),
            ),

            const SizedBox(height: 20),

            Text(
              widget.project.category.toUpperCase(),
              style: GoogleFonts.spaceMono(
                fontSize: 10,
                color: AKColors.accent,
                letterSpacing: 1.2,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              widget.project.title,
              style: GoogleFonts.sora(
                fontSize: 24,
                fontWeight: FontWeight.w800,
                color: AKColors.fg,
                letterSpacing: -0.5,
                height: 1.05,
              ),
            ),

            const SizedBox(height: 12),

            Text(
              widget.project.description,
              style: GoogleFonts.sora(
                fontSize: 12,
                color: const Color(0xFF666666),
                height: 1.75,
                fontWeight: FontWeight.w300,
              ),
            ),

            const SizedBox(height: 18),

            Wrap(
              spacing: 6,
              runSpacing: 6,
              children:
              widget.project.stack.map((t) => TechTag(t)).toList(),
            ),

            const SizedBox(height: 24),

            GestureDetector(
              onTap: () => Navigator.of(context).push(
                PageRouteBuilder(
                  pageBuilder: (_, __, ___) =>
                      ProjectDetailPage(project: widget.project),
                  transitionsBuilder: (_, anim, __, child) =>
                      FadeTransition(
                        opacity: anim,
                        child: child,
                      ),
                  transitionDuration: const Duration(milliseconds: 350),
                ),
              ),
              child: MouseRegion(
                cursor: SystemMouseCursors.click,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: _hover
                          ? AKColors.accent
                          : const Color(0xFF2A2A2A),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Open project',
                        style: GoogleFonts.spaceMono(
                          fontSize: 10,
                          color: _hover
                              ? AKColors.accent
                              : const Color(0xFF666666),
                          letterSpacing: 0.8,
                        ),
                      ),
                      const SizedBox(width: 8),
                      AnimatedDefaultTextStyle(
                        duration: const Duration(milliseconds: 200),
                        style: TextStyle(
                          color: _hover
                              ? AKColors.accent
                              : const Color(0xFF666666),
                          fontSize: 13,
                        ),
                        child: const Text('→'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Single phone with sliding screenshots ─────────────────────────────────────
class _SlidingPhoneMockup extends StatefulWidget {
  final List<String?> images;
  const _SlidingPhoneMockup({required this.images});

  @override
  State<_SlidingPhoneMockup> createState() => _SlidingPhoneMockupState();
}

class _SlidingPhoneMockupState extends State<_SlidingPhoneMockup> {
  int _current = 0;
  Timer? _timer;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _start() {
    if (widget.images.length <= 1) return;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 2), (_) {
      if (mounted) {
        setState(() => _current = (_current + 1) % widget.images.length);
      }
    });
  }

  void _stop() {
    _timer?.cancel();
    _timer = null;
    if (mounted) setState(() => _current = 0);
  }

  @override
  Widget build(BuildContext context) {
    final validImages = widget.images.where((e) => e != null).toList();

    return MouseRegion(
      onEnter: (_) => _start(),
      onExit: (_) => _stop(),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            decoration: BoxDecoration(
              color: const Color(0xFF1A1A1A),
              borderRadius: BorderRadius.circular(36),
              border:
              Border.all(color: const Color(0xFF2A2A2A), width: 2),
              boxShadow: const [
                BoxShadow(
                    color: Colors.black54,
                    blurRadius: 40,
                    offset: Offset(0, 20)),
              ],
            ),
            padding: const EdgeInsets.fromLTRB(7, 14, 7, 7),
            child: Column(
              children: [
                Container(
                  width: 50,
                  height: 5,
                  margin: const EdgeInsets.only(bottom: 8),
                  decoration: BoxDecoration(
                    color: const Color(0xFF2A2A2A),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                AspectRatio(
                  aspectRatio: 9 / 19.5,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(22),
                    child: validImages.isNotEmpty &&
                        _current < validImages.length
                        ? AnimatedSwitcher(
                      duration: const Duration(milliseconds: 500),
                      transitionBuilder: (child, anim) =>
                          SlideTransition(
                            position: Tween<Offset>(
                              begin: const Offset(1, 0),
                              end: Offset.zero,
                            ).animate(CurvedAnimation(
                              parent: anim,
                              curve: Curves.easeInOut,
                            )),
                            child: child,
                          ),
                      child: Image.asset(
                        validImages[_current]!,
                        key: ValueKey(_current),
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: double.infinity,
                      ),
                    )
                        : Container(
                      color: const Color(0xFF111111),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.phone_iphone,
                              color: Color(0xFF2A2A2A), size: 28),
                          const SizedBox(height: 6),
                          Text(
                            'SCREENSHOT\nCOMING SOON',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.spaceMono(
                              fontSize: 7,
                              color: const Color(0xFF333333),
                              letterSpacing: 0.8,
                              height: 1.6,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (validImages.length > 1) ...[
            const SizedBox(height: 14),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(validImages.length, (i) {
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  width: _current == i ? 18 : 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: _current == i
                        ? AKColors.accent
                        : const Color(0xFF333333),
                    borderRadius: BorderRadius.circular(3),
                  ),
                );
              }),
            ),
          ],
        ],
      ),
    );
  }
}