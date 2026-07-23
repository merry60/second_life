import 'package:flutter/material.dart';
import 'package:second_life/routes/app_routes.dart';

class CustomBottomNav extends StatelessWidget {
  final int activeIndex;
  const CustomBottomNav({Key? key, this.activeIndex = 1}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFEAEAEA), width: 1)),
      ),
      child: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildNavItem(
              icon: Icons.person_outline,
              label: 'Profile',
              isActive: activeIndex == 0,
              onTap: () {
                if (activeIndex != 0) {
                  Navigator.pushReplacementNamed(
                    context,
                    AppRoutes.sellerProfileScreen,
                  ); // Apne route ka naam check kar lein
                }
              },
            ),
            _buildNavItem(
              icon: Icons.home_outlined,
              label: 'Home',
              isActive: activeIndex == 1,
              onTap: () {
                if (activeIndex != 1) {
                  Navigator.pushReplacementNamed(context, '/seller_inventory');
                }
              },
            ),
            _buildNavItem(
              icon: Icons.list_alt,
              label: 'Listings',
              isActive: activeIndex == 2,
              onTap: () {
                if (activeIndex != 2) {
                  Navigator.pushReplacementNamed(
                    context,
                    AppRoutes.createListing,
                  );
                }
              },
            ),
            _buildNavItem(
              icon: Icons.shopping_bag_outlined,
              label: 'Orders',
              isActive: activeIndex == 3,
              onTap: () {
                if (activeIndex != 3) {
                  Navigator.pushReplacementNamed(
                    context,
                    AppRoutes.orderHistory,
                  ); // Apne route ka naam check kar lein
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required String label,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        decoration: isActive
            ? BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(24),
              )
            : const BoxDecoration(color: Colors.transparent),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 22,
              color: isActive ? Colors.white : Colors.black54,
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
                color: isActive ? Colors.white : Colors.black54,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
