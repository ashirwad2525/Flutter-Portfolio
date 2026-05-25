import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../data/constants.dart';

// ── Section label e.g. "// 01 — Expertise" ──────────────────────────────────
class SectionTag extends StatelessWidget {
  final String text;
  const SectionTag(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 40),
      child: Text(
        text,
        style: GoogleFonts.spaceMono(
          fontSize: 10,
          color: AKColors.accent,
          letterSpacing: 2.0,
        ),
      ),
    );
  }
}

// ── Tech pill tag ────────────────────────────────────────────────────────────
class TechTag extends StatelessWidget {
  final String label;
  const TechTag(this.label, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFF2A2A2A)),
      ),
      child: Text(
        label,
        style: GoogleFonts.spaceMono(
          fontSize: 10,
          color: const Color(0xFF666666),
          letterSpacing: 0.4,
        ),
      ),
    );
  }
}

// ── Phone mockup frame ───────────────────────────────────────────────────────
class PhoneMockup extends StatelessWidget {
  final String label;
  final String? assetImage;
  final bool large;

  const PhoneMockup({
    super.key,
    required this.label,
    this.assetImage,
    this.large = false,
  });

  @override
  Widget build(BuildContext context) {
    // No hardcoded width — fills whatever parent (AnimatedContainer) provides.
    // Wrap the entire widget in a LayoutBuilder so AspectRatio is always
    // resolved against a *finite* width and never causes vertical overflow.
    return LayoutBuilder(
      builder: (context, constraints) {
        // If the parent provides infinite width (e.g. unbounded Column),
        // fall back to a sensible default so AspectRatio doesn't blow up.
        final effectiveWidth = constraints.maxWidth.isFinite
            ? constraints.maxWidth
            : (large ? 220.0 : 160.0);

        // Phone body height derived from width + border + padding
        // inner screen width = effectiveWidth - 2*border(2) - 2*hPad(7) = effectiveWidth - 18
        // screen height = screenWidth * (19.5/9)
        // total frame height = topPad(12) + notch(5) + notchMargin(7) + screenHeight + bottomPad(7)
        // We don't need to compute this — just let the Column be intrinsic.

        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              decoration: BoxDecoration(
                color: const Color(0xFF1A1A1A),
                borderRadius: BorderRadius.circular(26),
                border: Border.all(color: const Color(0xFF2A2A2A), width: 2),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black54,
                    blurRadius: 32,
                    offset: Offset(0, 16),
                  ),
                ],
              ),
              padding: const EdgeInsets.fromLTRB(7, 12, 7, 7),
              // ── FIX: constrain to the resolved width so AspectRatio
              //    always works against a finite extent ──────────────────
              width: effectiveWidth,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // notch
                  Container(
                    width: 44,
                    height: 5,
                    margin: const EdgeInsets.only(bottom: 7),
                    decoration: BoxDecoration(
                      color: const Color(0xFF2A2A2A),
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  // screen
                  AspectRatio(
                    aspectRatio: 9 / 19.5,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(18),
                      child: assetImage != null
                          ? Image.asset(assetImage!, fit: BoxFit.cover)
                          : const _Placeholder(),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: effectiveWidth,
              child: Text(
                label.toUpperCase(),
                textAlign: TextAlign.center,
                style: GoogleFonts.spaceMono(
                  fontSize: 8,
                  color: AKColors.dim,
                  letterSpacing: 1.2,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _Placeholder extends StatelessWidget {
  const _Placeholder();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF111111),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.phone_iphone, color: Color(0xFF2A2A2A), size: 28),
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
    );
  }
}

// ── Divider line ─────────────────────────────────────────────────────────────
class AKDivider extends StatelessWidget {
  const AKDivider({super.key});
  @override
  Widget build(BuildContext context) =>
      const Divider(color: AKColors.line, height: 1, thickness: 1);
}

// ── Scrolling marquee ─────────────────────────────────────────────────────────
class MarqueeBar extends StatefulWidget {
  final List<String> items;
  const MarqueeBar({super.key, required this.items});

  @override
  State<MarqueeBar> createState() => _MarqueeBarState();
}

class _MarqueeBarState extends State<MarqueeBar>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 22),
    )..repeat();
    _anim = Tween<double>(begin: 0, end: 1).animate(_ctrl);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final doubled = [...widget.items, ...widget.items];
    return Container(
      decoration: const BoxDecoration(
        border: Border.symmetric(
          horizontal: BorderSide(color: AKColors.line),
        ),
      ),
      padding: const EdgeInsets.symmetric(vertical: 14),
      height: 44,
      child: AnimatedBuilder(
        animation: _anim,
        builder: (_, __) {
          return LayoutBuilder(builder: (ctx, cons) {
            const itemWidth = 160.0;
            final totalWidth = itemWidth * doubled.length;
            final offset = -(_anim.value * totalWidth / 2);
            return OverflowBox(
              maxWidth: double.infinity,
              alignment: Alignment.centerLeft,
              child: Transform.translate(
                offset: Offset(offset, 0),
                child: Row(
                  children: doubled.map((item) {
                    return SizedBox(
                      width: itemWidth,
                      child: Row(
                        children: [
                          Text(
                            item,
                            style: GoogleFonts.spaceMono(
                              fontSize: 11,
                              color: AKColors.dim,
                              letterSpacing: 1.2,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Text(
                            '✦',
                            style: GoogleFonts.spaceMono(
                              fontSize: 10,
                              color: AKColors.accent,
                            ),
                          ),
                          const SizedBox(width: 16),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
            );
          });
        },
      ),
    );
  }
}