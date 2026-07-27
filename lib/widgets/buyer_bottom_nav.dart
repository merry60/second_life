import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../routes/app_routes.dart';

class BuyerBottomNav extends StatelessWidget {
  final int activeIndex;

  const BuyerBottomNav({
    super.key,
    this.activeIndex = 0,
  });

  void _onTap(BuildContext context, int index) {
    if (index == activeIndex) return; // Already on this tab

    String route;
    switch (index) {
      case 0:
        route = AppRoutes.buyerHome;
        break;
      case 1:
        route = AppRoutes.buyerSearch;
        break;
      case 2:
        route = AppRoutes.buyerSaved;
        break;
      case 3:
        route = AppRoutes.buyerChats;
        break;
      case 4:
        route = AppRoutes.buyerProfile;
        break;
      default:
        return;
    }

    // Defer navigation to the next frame to avoid mouse_tracker assertion
    // errors on Flutter web when the widget is disposed mid-gesture.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Navigator.of(context).pushReplacementNamed(route);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(
            color: Colors.grey[200]!,
            width: 1,
          ),
        ),
      ),
      child: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildNavItem(context, 0, Icons.home_outlined, Icons.home, 'Home'),
            _buildNavItem(context, 1, Icons.search_outlined, Icons.search, 'Search'),
            _buildNavItem(context, 2, Icons.favorite_border, Icons.favorite, 'Saved'),
            _buildNavItem(context, 3, Icons.chat_bubble_outline, Icons.chat_bubble, 'Chats'),
            _buildNavItem(context, 4, Icons.person_outline, Icons.person, 'Profile'),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(BuildContext context, int index, IconData outlineIcon, IconData filledIcon, String label) {
    final bool isActive = index == activeIndex;

    return GestureDetector(
      onTap: () => _onTap(context, index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: isActive
            ? const EdgeInsets.symmetric(horizontal: 16, vertical: 8)
            : const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? Colors.black : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isActive ? filledIcon : outlineIcon,
              color: isActive ? Colors.white : Colors.grey[600],
              size: 24,
            ),
            ...[
              const SizedBox(height: 4),
              Text(
                label,
                style: GoogleFonts.dmSans(
                  fontSize: 10,
                  fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
                  color: isActive ? Colors.white : Colors.grey[600],
                ),
              ),
            ]
          ],
        ),
      ),
    );
  }
}
