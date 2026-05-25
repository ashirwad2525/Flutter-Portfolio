import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../data/constants.dart';
import '../widgets/widgets.dart';

class ProjectDetailPage extends StatefulWidget {
  final ProjectData project;

  const ProjectDetailPage({
    super.key,
    required this.project,
  });

  @override
  State<ProjectDetailPage> createState() => _ProjectDetailPageState();
}

class _ProjectDetailPageState extends State<ProjectDetailPage> {
  int _selectedImage = 0;

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < AKBreak.mobile;
    final px = isMobile ? 20.0 : 64.0;

    final images = widget.project.assetImages
        .where((e) => e != null)
        .cast<String>()
        .toList();

    return Scaffold(
      backgroundColor: AKColors.bg,

      appBar: AppBar(
        backgroundColor: AKColors.bg,
        elevation: 0,

        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: AKColors.fg,
            size: 20,
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),

        title: Text(
          widget.project.title,
          style: GoogleFonts.sora(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: AKColors.fg,
          ),
        ),

        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            height: 1,
            color: AKColors.line,
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ───────────────── HERO SECTION ─────────────────
            Container(
              padding: EdgeInsets.fromLTRB(px, 60, px, 60),

              decoration: const BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: AKColors.line),
                ),
              ),

              child: isMobile
                  ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildMeta(),
                  const SizedBox(height: 32),
                  _buildTitle(isMobile),
                  const SizedBox(height: 20),
                  _buildDescription(),
                  const SizedBox(height: 28),
                  _buildStack(),
                ],
              )
                  : Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Expanded(
                    flex: 3,
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [
                        _buildMeta(),
                        const SizedBox(height: 32),
                        _buildTitle(isMobile),
                        const SizedBox(height: 20),
                        _buildDescription(),
                        const SizedBox(height: 28),
                        _buildStack(),
                      ],
                    ),
                  ),

                  const SizedBox(width: 80),

                  Expanded(
                    flex: 2,
                    child: _buildHighlights(),
                  ),
                ],
              ),
            )
                .animate()
                .fadeIn(duration: 500.ms)
                .slideY(begin: 0.1, end: 0),

            // ───────────────── SCREENSHOTS ─────────────────
            if (images.isNotEmpty) ...[
              Container(
                padding: EdgeInsets.fromLTRB(px, 60, px, 60),

                decoration: const BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: AKColors.line),
                  ),
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Text(
                      'SCREENSHOTS',
                      style: GoogleFonts.spaceMono(
                        fontSize: 10,
                        color: AKColors.dim,
                        letterSpacing: 1.5,
                      ),
                    ),

                    const SizedBox(height: 40),

                    // ───── LARGE IMAGE ─────
                    Center(
                      child: SizedBox(
                        width: isMobile ? double.infinity : 450,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: Image.asset(
                            images[_selectedImage],
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 80),
                    // ───── THUMBNAILS ─────
                      if (images.length > 1)
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,

                        child: Row(
                          children: images.asMap().entries.map((e) {

                            final selected =
                                e.key == _selectedImage;

                            return GestureDetector(
                              onTap: () {
                                setState(() {
                                  _selectedImage = e.key;
                                });
                              },

                              child: AnimatedContainer(
                                duration:
                                const Duration(milliseconds: 200),

                                margin:
                                const EdgeInsets.only(right: 14),

                                width: 120,

                                decoration: BoxDecoration(
                                  borderRadius:
                                  BorderRadius.circular(18),

                                  border: Border.all(
                                    color: selected
                                        ? AKColors.accent
                                        : AKColors.line,

                                    width: selected ? 2 : 1,
                                  ),
                                ),

                                child: ClipRRect(
                                  borderRadius:
                                  BorderRadius.circular(16),

                                  child: AspectRatio(
                                    aspectRatio: 16 / 9,

                                    child: Image.asset(
                                      e.value,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                  ],
                ),
              )
                  .animate()
                  .fadeIn(duration: 600.ms, delay: 150.ms),
            ],

            // ───────────────── MOBILE HIGHLIGHTS ─────────────────
            if (isMobile) ...[
              Container(
                padding: EdgeInsets.fromLTRB(px, 48, px, 48),

                decoration: const BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: AKColors.line),
                  ),
                ),

                child: _buildHighlights(),
              )
                  .animate()
                  .fadeIn(duration: 600.ms, delay: 200.ms),
            ],
            const SizedBox(height: 80),

          ],
        ),
      ),
    );
  }

  // ───────────────── META ─────────────────
  Widget _buildMeta() {
    return Row(
      children: [

        Text(
          widget.project.index,
          style: GoogleFonts.spaceMono(
            fontSize: 11,
            color: AKColors.dim,
          ),
        ),

        const SizedBox(width: 20),

        Text(
          widget.project.category.toUpperCase(),
          style: GoogleFonts.spaceMono(
            fontSize: 11,
            color: AKColors.accent,
            letterSpacing: 1.2,
          ),
        ),
      ],
    );
  }

  // ───────────────── TITLE ─────────────────
  Widget _buildTitle(bool isMobile) {
    return Text(
      widget.project.title,

      style: GoogleFonts.sora(
        fontSize: isMobile ? 40 : 64,
        fontWeight: FontWeight.w800,
        color: AKColors.fg,
        height: 0.95,
        letterSpacing: -2,
      ),
    );
  }

  // ───────────────── DESCRIPTION ─────────────────
  Widget _buildDescription() {
    return Text(
      widget.project.description,

      style: GoogleFonts.sora(
        fontSize: 14,
        color: const Color(0xFF777777),
        height: 1.8,
        fontWeight: FontWeight.w300,
      ),
    );
  }

  // ───────────────── STACK ─────────────────
  Widget _buildStack() {
    return Wrap(
      spacing: 6,
      runSpacing: 6,
      children:
      widget.project.stack.map((t) => TechTag(t)).toList(),
    );
  }

  // ───────────────── HIGHLIGHTS ─────────────────
  Widget _buildHighlights() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Text(
          'HIGHLIGHTS',
          style: GoogleFonts.spaceMono(
            fontSize: 10,
            color: AKColors.dim,
            letterSpacing: 1.5,
          ),
        ),

        const SizedBox(height: 16),

        ...widget.project.highlights
            .asMap()
            .entries
            .map((e) {

          final isLast =
              e.key == widget.project.highlights.length - 1;

          return Container(
            padding:
            const EdgeInsets.symmetric(vertical: 14),

            decoration: BoxDecoration(
              border: isLast
                  ? null
                  : const Border(
                bottom: BorderSide(
                  color: AKColors.line,
                ),
              ),
            ),

            child: Row(
              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [

                Container(
                  margin: const EdgeInsets.only(top: 6),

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
                      height: 1.6,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }
}