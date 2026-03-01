import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../core/theme.dart';

class SharedNavbar extends StatelessWidget implements PreferredSizeWidget {
  final String activeRoute;

  const SharedNavbar({super.key, required this.activeRoute});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppTheme.navColor,
        border: Border(
          bottom: BorderSide(color: AppTheme.accentColor, width: 3),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            offset: Offset(0, 8),
            blurRadius: 20,
          )
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      child: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Logo
            Row(
              children: [
                const FaIcon(FontAwesomeIcons.scroll, color: Color(0xFFE3B37C), size: 28),
                const SizedBox(width: 10),
                Text(
                  'JEJAK SEJARAH',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: const Color(0xFFF5E6D3),
                    letterSpacing: 1,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
            // Links (Hidden on small screens in a real app, but showing here)
            if (MediaQuery.of(context).size.width > 600)
              Row(
                children: [
                  _navLink(context, 'Beranda', '/'),
                  const SizedBox(width: 32),
                  _navLink(context, 'Masuk', '/login'),
                  const SizedBox(width: 32),
                  _navLink(context, 'Library', '/library'),
                ],
              ),
          ],
        ),
      ),
    );
  }

  Widget _navLink(BuildContext context, String title, String route) {
    bool isActive = activeRoute == route;
    return InkWell(
      onTap: () {
        if (!isActive) {
          Navigator.pushNamed(context, route);
        }
      },
      child: Container(
        padding: const EdgeInsets.only(bottom: 4),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: isActive ? const Color(0xFFE3B37C) : Colors.transparent,
              width: 2,
            ),
          ),
        ),
        child: Text(
          title,
          style: TextStyle(
            color: isActive ? Colors.white : const Color(0xFFF0E1D0),
            fontWeight: FontWeight.w500,
            fontSize: 16,
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(80);
}
