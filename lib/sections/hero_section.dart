import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../data/constants.dart';
import '../widgets/widgets.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final isMobile = w < AKBreak.mobile;
    final nameSize = (w * 0.095).clamp(48.0, 130.0);
    final px = isMobile ? 20.0 : 48.0;

    return Container(
      constraints: const BoxConstraints(minHeight: 520),
      padding: EdgeInsets.fromLTRB(px, 80, px, 64),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // eyebrow
          Row(
            children: [
              Container(width: 32, height: 1, color: AKColors.accent),
              const SizedBox(width: 12),
              Text(
                'Flutter Dev · Full-Stack · AI',
                style: GoogleFonts.spaceMono(
                  fontSize: 11,
                  color: AKColors.accent,
                  letterSpacing: 2,
                ),
              ),
            ],
          )
              .animate()
              .fadeIn(duration: 600.ms, delay: 100.ms)
              .slideY(begin: 0.3, end: 0),
          const SizedBox(height: 28),

          // name
          RichText(
            text: TextSpan(children: [
              TextSpan(
                text: 'ASHIRWAD\n',
                style: GoogleFonts.sora(
                  fontSize: nameSize,
                  fontWeight: FontWeight.w800,
                  color: AKColors.fg,
                  height: 0.92,
                  letterSpacing: -nameSize * 0.03,
                ),
              ),
              TextSpan(
                text: 'KATHA',
                style: GoogleFonts.sora(
                  fontSize: nameSize,
                  fontWeight: FontWeight.w800,
                  height: 0.92,
                  letterSpacing: -nameSize * 0.03,
                  foreground: Paint()
                    ..style = PaintingStyle.stroke
                    ..strokeWidth = 1
                    ..color = AKColors.fg.withOpacity(0.25),
                ),
              ),
              TextSpan(
                text: 'VATE',
                style: GoogleFonts.sora(
                  fontSize: nameSize,
                  fontWeight: FontWeight.w800,
                  color: AKColors.accent,
                  height: 0.92,
                  letterSpacing: -nameSize * 0.03,
                ),
              ),
            ]),
          )
              .animate()
              .fadeIn(duration: 700.ms, delay: 200.ms)
              .slideY(begin: 0.2, end: 0),

          const SizedBox(height: 48),
          const AKDivider(),
          const SizedBox(height: 32),

          // bottom row
          isMobile
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _Desc(),
                    const SizedBox(height: 28),
                    _Stats(),
                  ],
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(child: _Desc()),
                    _Stats(),
                  ],
                ),
        ],
      ),
    );
  }
}

class _Desc extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(children: [
        TextSpan(
          text: 'I build ',
          style: GoogleFonts.sora(
              fontSize: 15, color: const Color(0xFF888888), height: 1.75, fontWeight: FontWeight.w300),
        ),
        TextSpan(
          text: 'cross-platform apps',
          style: GoogleFonts.sora(
              fontSize: 15, color: AKColors.fg, height: 1.75, fontWeight: FontWeight.w600),
        ),
        TextSpan(
          text: ', full-stack products, and AI systems. Mobile-first, performance-obsessed, detail-driven.',
          style: GoogleFonts.sora(
              fontSize: 15, color: const Color(0xFF888888), height: 1.75, fontWeight: FontWeight.w300),
        ),
      ]),
    )
        .animate()
        .fadeIn(duration: 600.ms, delay: 400.ms)
        .slideY(begin: 0.2, end: 0);
  }
}

class _Stats extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _Stat('8+', 'Projects'),
        const SizedBox(width: 48),
        _Stat('4', 'Stacks'),
        const SizedBox(width: 48),
        _Stat('3', 'AI Systems'),
      ],
    )
        .animate()
        .fadeIn(duration: 600.ms, delay: 500.ms)
        .slideY(begin: 0.2, end: 0);
  }
}

class _Stat extends StatelessWidget {
  final String value, label;
  const _Stat(this.value, this.label);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          style: GoogleFonts.spaceMono(
            fontSize: 32,
            color: AKColors.fg,
            fontWeight: FontWeight.w700,
          ),
        ),
        Text(
          label.toUpperCase(),
          style: GoogleFonts.spaceMono(
            fontSize: 9,
            color: AKColors.dim,
            letterSpacing: 1.2,
          ),
        ),
      ],
    );
  }
}
