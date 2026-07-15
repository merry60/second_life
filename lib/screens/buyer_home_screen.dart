import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../routes/app_routes.dart';
import '../widgets/buyer_bottom_nav.dart';

class BuyerHomeScreen extends StatelessWidget {
  const BuyerHomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 16),
              _buildPerspectiveSwitch(context),
              const SizedBox(height: 32),
              _buildCuratedHeader(),
              const SizedBox(height: 16),
              _buildProductGrid(),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const BuyerBottomNav(activeIndex: 0),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
      leading: IconButton(
        icon: const Icon(Icons.menu, color: Colors.black),
        onPressed: () {},
      ),
      title: Text(
        'SecondLife',
        style: GoogleFonts.dmSans(
          fontSize: 22,
          fontWeight: FontWeight.w800,
          color: Colors.black,
        ),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.shopping_bag_outlined, color: Colors.black),
          onPressed: () {},
        ),
      ],
    );
  }

  Widget _buildPerspectiveSwitch(BuildContext context) {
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
          width: 280, // Bounded width to match proportions
          height: 56,
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: const Color(0xFFF0F0F0),
            borderRadius: BorderRadius.circular(30),
          ),
          child: Row(
            children: [
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(28),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.shopping_cart_outlined, color: Colors.white, size: 18),
                      const SizedBox(width: 8),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Buyer',
                            style: GoogleFonts.dmSans(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w500, height: 1.1),
                          ),
                          Text(
                            'Mode',
                            style: GoogleFonts.dmSans(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w500, height: 1.1),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    Navigator.of(context).pushReplacementNamed(AppRoutes.sellerInventory);
                  },
                  child: Container(
                    color: Colors.transparent,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.storefront_outlined, color: Colors.grey[600], size: 18),
                        const SizedBox(width: 8),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Seller',
                              style: GoogleFonts.dmSans(color: Colors.grey[600], fontSize: 12, fontWeight: FontWeight.w500, height: 1.1),
                            ),
                            Text(
                              'Mode',
                              style: GoogleFonts.dmSans(color: Colors.grey[600], fontSize: 12, fontWeight: FontWeight.w500, height: 1.1),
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

  Widget _buildCuratedHeader() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Curated for You',
                style: GoogleFonts.dmSans(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Exceptional pieces, re-lived by the\ncommunity.',
                style: GoogleFonts.dmSans(
                  fontSize: 14,
                  color: Colors.grey[600],
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
        InkWell(
          onTap: () {},
          child: Padding(
            padding: const EdgeInsets.only(bottom: 4.0),
            child: Text(
              'View\nAll',
              textAlign: TextAlign.right,
              style: GoogleFonts.dmSans(
                fontSize: 14,
                color: const Color(0xFF755C41),
                fontWeight: FontWeight.w600,
                decoration: TextDecoration.underline,
                height: 1.4,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildProductGrid() {
    final products = [
      {
        'image': 'assets/images/image copy 18.png',
        'title': 'Vintage Heritage Trench',
        'price': '\$320',
        'size': 'Size M',
        'tag': 'RARE',
        'tagColor': Colors.black,
        'tagTextColor': Colors.white,
      },
      {
        'image': 'assets/images/image copy 19.png',
        'title': 'Artisan Leather Boots',
        'price': '\$215',
        'size': 'Size 42',
      },
      {
        'image': 'assets/images/image copy 20.png',
        'title': 'Pure Wool Oversized Knit',
        'price': '\$95',
        'size': 'Size S',
      },
      {
        'image': 'assets/images/image copy 14.png',
        'title': 'Sustainable Gold Hoops',
        'price': '\$55',
        'size': 'OS',
        'tag': 'PREMIUM',
        'tagColor': const Color(0xFF8D6E63), // Brown/Gold color
        'tagTextColor': Colors.white,
      },
    ];

    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 24,
        childAspectRatio: 0.65, // Adjusted to prevent aggressive cropping
      ),
      itemCount: products.length,
      itemBuilder: (context, index) {
        final product = products[index];
        return _buildProductCard(
          imageUrl: product['image'] as String,
          title: product['title'] as String,
          price: product['price'] as String,
          size: product['size'] as String,
          tag: product['tag'] as String?,
          tagColor: product['tagColor'] as Color?,
          tagTextColor: product['tagTextColor'] as Color?,
        );
      },
    );
  }

  Widget _buildProductCard({
    required String imageUrl,
    required String title,
    required String price,
    required String size,
    String? tag,
    Color? tagColor,
    Color? tagTextColor,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Stack(
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  image: DecorationImage(
                    image: AssetImage(imageUrl),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Positioned(
                top: 8,
                right: 8,
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.favorite_border, size: 16, color: Colors.black),
                ),
              ),
              if (tag != null)
                Positioned(
                  bottom: 8,
                  left: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                    decoration: BoxDecoration(
                      color: tagColor ?? Colors.black,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      tag,
                      style: GoogleFonts.dmSans(
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.5,
                        color: tagTextColor ?? Colors.white,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Text(
          title,
          style: GoogleFonts.dmSans(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
            height: 1.2,
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 4),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              price,
              style: GoogleFonts.dmSans(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            Text(
              size,
              style: GoogleFonts.dmSans(
                fontSize: 12,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
