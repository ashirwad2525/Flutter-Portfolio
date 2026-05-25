import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../data/constants.dart';

class AKNav extends StatelessWidget implements PreferredSizeWidget {
  final void Function(String) onNav;
  const AKNav({super.key, required this.onNav});

  @override
  Size get preferredSize => const Size.fromHeight(60);

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < AKBreak.mobile;
    return Container(
      height: 60,
      decoration: const BoxDecoration(
        color: Color(0xEC0C0C0C),
        border: Border(bottom: BorderSide(color: AKColors.line)),
      ),
      padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 48),
      child: Row(
        children: [
          // logo
          Text(
            'AK/',
            style: GoogleFonts.spaceMono(
              fontSize: 13,
              color: AKColors.accent,
              letterSpacing: 0.5,
              fontWeight: FontWeight.w700,
            ),
          ),
          const Spacer(),
          if (!isMobile) ...[
            _NavLink('Skills',   () => onNav('skills')),
            const SizedBox(width: 36),
            _NavLink('Work',     () => onNav('work')),
            const SizedBox(width: 36),
            _NavLink('Contact',  () => onNav('contact')),
            const SizedBox(width: 32),
          ],
          // hire me CTA
          GestureDetector(
            onTap: () => onNav('contact'),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
              color: AKColors.accent,
              child: Text(
                'HIRE ME',
                style: GoogleFonts.spaceMono(
                  fontSize: 11,
                  color: AKColors.accentDark,
                  letterSpacing: 0.6,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _NavLink extends StatefulWidget {
  final String label;
  final VoidCallback onTap;
  const _NavLink(this.label, this.onTap);

  @override
  State<_NavLink> createState() => _NavLinkState();
}

class _NavLinkState extends State<_NavLink> {
  bool _hover = false;
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit:  (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Text(
          widget.label.toUpperCase(),
          style: GoogleFonts.spaceMono(
            fontSize: 11,
            color: _hover ? AKColors.fg : AKColors.dim,
            letterSpacing: 0.8,
          ),
        ),
      ),
    );
  }
}
