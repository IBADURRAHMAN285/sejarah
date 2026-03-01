import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../core/theme.dart';

class SharedFooter extends StatelessWidget {
  const SharedFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1A262E),
        border: const Border(
          top: BorderSide(color: AppTheme.accentColor, width: 8),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 60),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth > 800) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildAbout(),
                    _buildExplore(),
                    _buildCommunity(),
                    _buildNewsletter(),
                  ],
                );
              } else {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildAbout(),
                    const SizedBox(height: 40),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildExplore(),
                        _buildCommunity(),
                      ],
                    ),
                    const SizedBox(height: 40),
                    _buildNewsletter(),
                  ],
                );
              }
            },
          ),
          const SizedBox(height: 40),
          Container(
            padding: const EdgeInsets.only(top: 30),
            decoration: const BoxDecoration(
              border: Border(top: BorderSide(color: Color(0xFF4A423B))),
            ),
            child: const Center(
              child: Text(
                '© 2025 Jejak Sejarah — Merawat Ingatan, Menemukan Makna.\nGambar oleh Unsplash (ilustrasi).',
                textAlign: TextAlign.center,
                style: TextStyle(color: Color(0xFFCDC1B2), fontSize: 14),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildAbout() {
    return SizedBox(
      width: 300,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Jejak Sejarah',
            style: TextStyle(
              fontSize: 24,
              color: Color(0xFFEBD5BC),
              fontFamily: 'Playfair Display',
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Platform edukasi sejarah yang dikemas secara naratif dan visual. Menghubungkan masa lalu dengan perspektif masa kini.',
            style: TextStyle(color: Color(0xFFCDC1B2), height: 1.8),
          ),
          const SizedBox(height: 24),
          Row(
            spacing: 20,
            children: [
              _socialIcon(FontAwesomeIcons.instagram),
              _socialIcon(FontAwesomeIcons.youtube),
              _socialIcon(FontAwesomeIcons.twitter),
              _socialIcon(FontAwesomeIcons.spotify),
            ],
          )
        ],
      ),
    );
  }

  Widget _socialIcon(IconData icon) {
    return InkWell(
      onTap: () {},
      child: FaIcon(icon, color: const Color(0xFFDCCBB8), size: 24),
    );
  }

  Widget _buildExplore() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Jelajahi',
          style: TextStyle(
            fontSize: 20,
            color: Color(0xFFEBD5BC),
            fontFamily: 'Playfair Display',
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 20),
        _footerLink('Era & Peradaban'),
        _footerLink('Biografi Tokoh'),
        _footerLink('Artikel & Esai'),
        _footerLink('Galeri Arsip'),
      ],
    );
  }

  Widget _buildCommunity() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Komunitas',
          style: TextStyle(
            fontSize: 20,
            color: Color(0xFFEBD5BC),
            fontFamily: 'Playfair Display',
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 20),
        _footerLink('Podcast Sejarah'),
        _footerLink('Forum Diskusi'),
        _footerLink('Event & Webinar'),
        _footerLink('Newsletter'),
      ],
    );
  }

  Widget _buildNewsletter() {
    return SizedBox(
      width: 250,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Newsletter',
            style: TextStyle(
              fontSize: 20,
              color: Color(0xFFEBD5BC),
              fontFamily: 'Playfair Display',
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Dapatkan artikel terbaru langsung di emailmu',
            style: TextStyle(color: Color(0xFFCDC1B2)),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'email@anda.com',
                    hintStyle: const TextStyle(color: Colors.white54),
                    filled: true,
                    fillColor: AppTheme.navColor,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    enabledBorder: const OutlineInputBorder(
                      borderRadius: BorderRadius.horizontal(left: Radius.circular(40)),
                      borderSide: BorderSide(color: AppTheme.accentColor, width: 1),
                    ),
                    focusedBorder: const OutlineInputBorder(
                      borderRadius: BorderRadius.horizontal(left: Radius.circular(40)),
                      borderSide: BorderSide(color: AppTheme.accentColor, width: 2),
                    ),
                  ),
                  style: const TextStyle(color: Colors.white),
                ),
              ),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.accentColor,
                  foregroundColor: AppTheme.navColor,
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.horizontal(right: Radius.circular(40)),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 15),
                  elevation: 0,
                ),
                child: const FaIcon(FontAwesomeIcons.paperPlane, size: 18),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _footerLink(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: () {},
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const FaIcon(FontAwesomeIcons.chevronRight, size: 12, color: Color(0xFFCFBFAD)),
            const SizedBox(width: 8),
            Text(
              title,
              style: const TextStyle(color: Color(0xFFCFBFAD), fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
