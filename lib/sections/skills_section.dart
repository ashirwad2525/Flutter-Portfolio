import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../data/constants.dart';
import '../widgets/widgets.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < AKBreak.mobile;
    final isTablet = MediaQuery.of(context).size.width < AKBreak.tablet;
    final px = isMobile ? 20.0 : 48.0;
    final cols = isMobile ? 2 : (isTablet ? 2 : 4);

    return Container(
      padding: EdgeInsets.fromLTRB(px, 80, px, 80),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AKColors.line)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionTag('// 01 — Expertise'),
          Container(
            decoration: BoxDecoration(border: Border.all(color: AKColors.line)),
            child: _buildGrid(cols),
          )
              .animate()
              .fadeIn(duration: 600.ms, delay: 200.ms)
              .slideY(begin: 0.2, end: 0),
        ],
      ),
    );
  }

  Widget _buildGrid(int cols) {
    final rows = <Widget>[];
    for (int i = 0; i < skills.length; i += cols) {
      final rowSkills = skills.sublist(i, (i + cols).clamp(0, skills.length));
      if (rows.isNotEmpty) {
        rows.add(const Divider(color: AKColors.line, height: 1));
      }
      rows.add(
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: rowSkills.asMap().entries.map((e) {
              return Expanded(
                child: _SkillCard(
                  skill: e.value,
                  showBorder: e.key < rowSkills.length - 1,
                ),
              );
            }).toList(),
          ),
        ),
      );
    }
    return Column(children: rows);
  }
}

class _SkillCard extends StatefulWidget {
  final SkillData skill;
  final bool showBorder;
  const _SkillCard({required this.skill, required this.showBorder});

  @override
  State<_SkillCard> createState() => _SkillCardState();
}

class _SkillCardState extends State<_SkillCard> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit:  (_) => setState(() => _hover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        decoration: BoxDecoration(
          color: _hover ? const Color(0xFF111111) : Colors.transparent,
          border: Border(
            right: widget.showBorder
                ? const BorderSide(color: AKColors.line)
                : BorderSide.none,
          ),
        ),
        padding: const EdgeInsets.all(28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.skill.number,
              style: GoogleFonts.spaceMono(
                fontSize: 10, color: AKColors.dim, letterSpacing: 0.8),
            ),
            const SizedBox(height: 20),
            Text(
              widget.skill.title,
              style: GoogleFonts.sora(
                fontSize: 17, fontWeight: FontWeight.w700, color: AKColors.fg),
            ),
            const SizedBox(height: 18),
            ...widget.skill.items.asMap().entries.map((e) {
              final isLast = e.key == widget.skill.items.length - 1;
              return Container(
                padding: const EdgeInsets.symmetric(vertical: 7),
                decoration: BoxDecoration(
                  border: isLast
                      ? null
                      : const Border(
                          bottom: BorderSide(color: AKColors.line)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      e.value,
                      style: GoogleFonts.sora(
                        fontSize: 12,
                        color: _hover
                            ? const Color(0xFFAAAAAA)
                            : const Color(0xFF777777),
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      width: 18,
                      height: 2,
                      color: _hover ? AKColors.accent : AKColors.line,
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
