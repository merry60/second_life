import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomBottomNav extends StatelessWidget {
  final int activeIndex;
  const CustomBottomNav({Key? key, this.activeIndex = 1}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(color: Color(0xFFEAEAEA), width: 1),
        ),
      ),
      child: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildNavItem(
              assetPath: 'assets/logos/Link (3).svg',
              isActive: activeIndex == 0,
              onTap: () {},
            ),
            _buildNavItem(
              assetPath: 'assets/logos/Link.svg',
              isActive: activeIndex == 1,
              onTap: () {},
            ),
            _buildNavItem(
              assetPath: 'assets/logos/Link (1).svg',
              isActive: activeIndex == 2,
              onTap: () {},
            ),
            _buildNavItem(
              assetPath: 'assets/logos/Link (2).svg',
              isActive: activeIndex == 3,
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required String assetPath,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        decoration: isActive
            ? BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(16),
              )
            : const BoxDecoration(
                color: Colors.transparent,
              ),
        child: SvgPicture.asset(
          assetPath,
          height: 40,
          colorFilter: isActive
              ? const ColorFilter.mode(Colors.white, BlendMode.srcIn)
              : null,
        ),
      ),
    );
  }
}
