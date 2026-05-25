import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import '../data/constants.dart';
//import '../widgets/widgets.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < AKBreak.mobile;
    final px = isMobile ? 20.0 : 48.0;

    return Container(
      padding: EdgeInsets.fromLTRB(px, 80, px, 100),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AKColors.line)),
      ),
      child: isMobile
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _ContactLeft(),
                const SizedBox(height: 48),
                _ContactForm(),
              ],
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(right: 80),
                    child: _ContactLeft(),
                  ),
                ),
                const VerticalDivider(color: AKColors.line, width: 1),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 80),
                    child: _ContactForm(),
                  ),
                ),
              ],
            ),
    )
        .animate()
        .fadeIn(duration: 600.ms, delay: 200.ms)
        .slideY(begin: 0.15, end: 0);
  }
}

class _ContactLeft extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(children: [
            TextSpan(
              text: 'OPEN TO\nNEW\n',
              style: GoogleFonts.sora(
                fontSize: 60,
                fontWeight: FontWeight.w800,
                color: AKColors.fg,
                height: 0.95,
                letterSpacing: -2,
              ),
            ),
            TextSpan(
              text: 'ROLES.',
              style: GoogleFonts.sora(
                fontSize: 60,
                fontWeight: FontWeight.w800,
                height: 0.95,
                letterSpacing: -2,
                foreground: Paint()
                  ..style = PaintingStyle.stroke
                  ..strokeWidth = 1
                  ..color = AKColors.fg.withOpacity(0.2),
              ),
            ),
          ]),
        ),
        const SizedBox(height: 28),
        Text(
          "I'm actively looking for full-time roles in Flutter, full-stack, or AI. If you're building something great and need someone who ships - let's talk.",
          style: GoogleFonts.sora(
            fontSize: 14,
            color: const Color(0xFF666666),
            height: 1.85,
            fontWeight: FontWeight.w300,
          ),
        ),
        const SizedBox(height: 40),
        ...contactLinks.map((link) => _ContactLinkTile(link)),
      ],
    );
  }
}

class _ContactLinkTile extends StatefulWidget {
  final ContactLink link;
  const _ContactLinkTile(this.link);

  @override
  State<_ContactLinkTile> createState() => _ContactLinkTileState();
}

class _ContactLinkTileState extends State<_ContactLinkTile> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => launchUrl(Uri.parse(widget.link.url)),
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hover = true),
        onExit:  (_) => setState(() => _hover = false),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.only(bottom: 1),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          decoration: BoxDecoration(
            color: _hover ? AKColors.accent : const Color(0xFF111111),
            border: Border.all(
              color: _hover ? AKColors.accent : AKColors.line,
            ),
          ),
          child: Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.link.label.toUpperCase(),
                    style: GoogleFonts.spaceMono(
                      fontSize: 9,
                      color: _hover
                          ? AKColors.accentDark.withOpacity(0.6)
                          : AKColors.dim,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    widget.link.value,
                    style: GoogleFonts.sora(
                      fontSize: 13,
                      color: _hover ? AKColors.accentDark : AKColors.fg,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              const Spacer(),
              AnimatedSlide(
                offset: _hover ? const Offset(0.15, -0.15) : Offset.zero,
                duration: const Duration(milliseconds: 200),
                child: Text(
                  '↗',
                  style: TextStyle(
                    fontSize: 16,
                    color: _hover ? AKColors.accentDark : AKColors.fg,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ContactForm extends StatefulWidget {
  @override
  State<_ContactForm> createState() => _ContactFormState();
}

class _ContactFormState extends State<_ContactForm> {
  final _nameCtrl    = TextEditingController();
  final _emailCtrl   = TextEditingController();
  final _messageCtrl = TextEditingController();

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _messageCtrl.dispose();
    super.dispose();
  }

  void _send() {
    final name    = _nameCtrl.text.trim();
    final email   = _emailCtrl.text.trim();
    final message = _messageCtrl.text.trim();
    if (name.isEmpty || email.isEmpty || message.isEmpty) return;

    final uri = Uri(
      scheme: 'mailto',
      path: 'ashirwadkathavate25@gmail.com',
      query: 'subject=Portfolio Inquiry from $name&body=$message\n\nFrom: $name\nEmail: $email',
    );
    launchUrl(uri);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Get in touch',
          style: GoogleFonts.sora(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: AKColors.fg,
            letterSpacing: -0.3,
          ),
        ),
        const SizedBox(height: 28),
        _Field(label: 'Name',    ctrl: _nameCtrl,    hint: 'Your name'),
        _Field(label: 'Email',   ctrl: _emailCtrl,   hint: 'you@example.com'),
        _Field(label: 'Message', ctrl: _messageCtrl, hint: 'Tell me about the role or opportunity...', multiline: true),
        const SizedBox(height: 4),
        _SubmitButton(onTap: _send),
      ],
    );
  }
}

class _Field extends StatefulWidget {
  final String label, hint;
  final TextEditingController ctrl;
  final bool multiline;
  const _Field({required this.label, required this.ctrl, required this.hint, this.multiline = false});

  @override
  State<_Field> createState() => _FieldState();
}

class _FieldState extends State<_Field> {
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.label.toUpperCase(),
            style: GoogleFonts.spaceMono(
                fontSize: 9, color: AKColors.dim, letterSpacing: 1.2),
          ),
          const SizedBox(height: 8),
          Focus(
            onFocusChange: (v) => setState(() => _focused = v),
            child: TextField(
              controller: widget.ctrl,
              maxLines: widget.multiline ? 4 : 1,
              style: GoogleFonts.sora(
                  fontSize: 13, color: AKColors.fg, fontWeight: FontWeight.w300),
              cursorColor: AKColors.accent,
              decoration: InputDecoration(
                hintText: widget.hint,
                hintStyle: GoogleFonts.sora(
                    fontSize: 13,
                    color: const Color(0xFF333333),
                    fontWeight: FontWeight.w300),
                filled: true,
                fillColor: const Color(0xFF111111),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.zero,
                  borderSide: const BorderSide(color: AKColors.line),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.zero,
                  borderSide: BorderSide(
                    color: _focused ? const Color(0xFF333333) : AKColors.line,
                  ),
                ),
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SubmitButton extends StatefulWidget {
  final VoidCallback onTap;
  const _SubmitButton({required this.onTap});

  @override
  State<_SubmitButton> createState() => _SubmitButtonState();
}

class _SubmitButtonState extends State<_SubmitButton> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit:  (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 15),
          color: _hover ? const Color(0xFFCCE830) : AKColors.accent,
          child: Center(
            child: Text(
              'REACH OUT →',
              style: GoogleFonts.spaceMono(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: AKColors.accentDark,
                letterSpacing: 1.2,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
