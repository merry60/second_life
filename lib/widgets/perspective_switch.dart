import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../routes/app_routes.dart';

enum AppPerspective { buyer, seller }

class PerspectiveSwitch extends StatelessWidget {
  final AppPerspective activePerspective;

  const PerspectiveSwitch({
    super.key,
    required this.activePerspective,
  });

  @override
  Widget build(BuildContext context) {
    final bool isBuyer = activePerspective == AppPerspective.buyer;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          'SWITCH PERSPECTIVE',
          style: GoogleFonts.dmSans(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.5,
            color: Colors.grey[600],
          ),
        ),
        const SizedBox(height: 12),
        Container(
          width: 280,
          height: 56,
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: const Color(0xFFF0F0F0),
            borderRadius: BorderRadius.circular(30),
          ),
          child: Row(
            children: [
              // Buyer Mode Button
              Expanded(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: isBuyer
                      ? null
                      : () {
                          Navigator.of(context).pushReplacementNamed(AppRoutes.buyerHome);
                        },
                  child: Container(
                    decoration: BoxDecoration(
                      color: isBuyer ? Colors.black : Colors.transparent,
                      borderRadius: BorderRadius.circular(28),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.shopping_cart_outlined,
                          color: isBuyer ? Colors.white : Colors.grey[600],
                          size: 18,
                        ),
                        const SizedBox(width: 8),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Buyer',
                              style: GoogleFonts.dmSans(
                                color: isBuyer ? Colors.white : Colors.grey[600],
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                height: 1.1,
                              ),
                            ),
                            Text(
                              'Mode',
                              style: GoogleFonts.dmSans(
                                color: isBuyer ? Colors.white : Colors.grey[600],
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                height: 1.1,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              // Seller Mode Button
              Expanded(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: !isBuyer
                      ? null
                      : () {
                          Navigator.of(context).pushReplacementNamed(AppRoutes.sellerInventory);
                        },
                  child: Container(
                    decoration: BoxDecoration(
                      color: !isBuyer ? Colors.black : Colors.transparent,
                      borderRadius: BorderRadius.circular(28),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.storefront_outlined,
                          color: !isBuyer ? Colors.white : Colors.grey[600],
                          size: 18,
                        ),
                        const SizedBox(width: 8),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Seller',
                              style: GoogleFonts.dmSans(
                                color: !isBuyer ? Colors.white : Colors.grey[600],
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                height: 1.1,
                              ),
                            ),
                            Text(
                              'Mode',
                              style: GoogleFonts.dmSans(
                                color: !isBuyer ? Colors.white : Colors.grey[600],
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                height: 1.1,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
