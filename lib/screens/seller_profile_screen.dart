import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:second_life/routes/app_routes.dart' show AppRoutes;
import 'package:supabase_flutter/supabase_flutter.dart';
import '../widgets/custom_bottom_nav.dart';

class SellerProfileScreen extends StatefulWidget {
  const SellerProfileScreen({Key? key}) : super(key: key);

  @override
  State<SellerProfileScreen> createState() => _SellerProfileScreenState();
}

class _SellerProfileScreenState extends State<SellerProfileScreen> {
  final _supabase = Supabase.instance.client;

  @override
  Widget build(BuildContext context) {
    final currentUserId = _supabase.auth.currentUser?.id;

    return Theme(
      data: Theme.of(context).copyWith(
        textTheme: GoogleFonts.dmSansTextTheme(Theme.of(context).textTheme),
      ),
      child: Scaffold(
        backgroundColor: const Color(0xFFFAFAFA),
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.menu, color: Colors.black),
            onPressed: () {},
          ),
          title: Text(
            'SecondLife',
            style: GoogleFonts.dmSans(
              color: Colors.black,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
          actions: [
            IconButton(
              icon: const Icon(
                Icons.shopping_bag_outlined,
                color: Colors.black,
              ),
              onPressed: () {},
            ),
          ],
        ),
        body: currentUserId == null
            ? const Center(child: Text('Please log in to view profile.'))
            : SingleChildScrollView(
                child: Column(
                  children: [
                    const SizedBox(height: 16),
                    // 1. LIVE PROFILE HEADER
                    FutureBuilder<Map<String, dynamic>?>(
                      future: _supabase
                          .from('profiles')
                          .select()
                          .eq('id', currentUserId)
                          .maybeSingle(),
                      builder: (context, snapshot) {
                        if (snapshot.connectionState ==
                            ConnectionState.waiting) {
                          return const Center(
                            child: Padding(
                              padding: EdgeInsets.all(20),
                              child: CircularProgressIndicator(),
                            ),
                          );
                        }

                        if (snapshot.hasError) {
                          debugPrint('Profile Fetch Error: ${snapshot.error}');
                        }

                        // Agar database se row mil gayi toh wo data use karein
                        final profileData =
                            snapshot.data ??
                            {
                              'name': 'User',
                              'city': 'Pakistan',
                              'bio': 'Welcome to SecondLife',
                            };

                        return _buildProfileHeader(profileData);
                      },
                    ),
                    const SizedBox(height: 24),

                    // 2. STATS GRID (Counts can be made dynamic later, structure ready)
                    _buildStatsGrid(),
                    const SizedBox(height: 24),

                    // 3. MENU LIST
                    _buildMenuList(),
                    const SizedBox(height: 32),

                    // 4. LIVE RECENT ACTIVE LISTINGS
                    _buildRecentActiveListings(currentUserId),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
        bottomNavigationBar: const CustomBottomNav(
          activeIndex: 0,
        ), // Profile index is usually 0 based on our CustomBottomNav
      ),
    );
  }

  Widget _buildProfileHeader(Map<String, dynamic> profileData) {
    final name = profileData['name'] ?? 'Unknown User';
    final city = profileData['city'] ?? 'No Location';
    final bio = profileData['bio'] ?? 'Welcome to my SecondLife shop!';
    final avatarUrl = profileData['avatar_url'];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        children: [
          // Profile Picture with Badge
          Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.bottomRight,
            children: [
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.grey[200],
                  border: Border.all(color: Colors.white, width: 4),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      spreadRadius: 2,
                    ),
                  ],
                  image: avatarUrl != null && avatarUrl.toString().isNotEmpty
                      ? DecorationImage(
                          image: NetworkImage(avatarUrl),
                          fit: BoxFit.cover,
                        )
                      : null,
                ),
                child: avatarUrl == null || avatarUrl.toString().isEmpty
                    ? const Icon(Icons.person, size: 50, color: Colors.grey)
                    : null,
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: const Color(0xFF8B6B42),
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  child: const Icon(Icons.check, color: Colors.white, size: 14),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Name
          Text(
            name,
            style: GoogleFonts.dmSans(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 16),
          // Edit Profile Button
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              onPressed: () {
                // Navigate to Edit Profile Screen
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 0,
              ),
              child: Text(
                'Edit Profile',
                style: GoogleFonts.dmSans(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          // Location and Rating
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.location_on_outlined,
                size: 16,
                color: Colors.black54,
              ),
              const SizedBox(width: 4),
              Text(
                city,
                style: GoogleFonts.dmSans(fontSize: 14, color: Colors.black54),
              ),
              const SizedBox(width: 16),
              const Icon(Icons.star, size: 16, color: Color(0xFF8B6B42)),
              const SizedBox(width: 4),
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: '4.8 ',
                      style: GoogleFonts.dmSans(
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    TextSpan(
                      text: '(124 reviews)',
                      style: GoogleFonts.dmSans(color: Colors.black54),
                    ),
                  ],
                ),
                style: const TextStyle(fontSize: 14),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Bio
          Text(
            bio,
            textAlign: TextAlign.center,
            style: GoogleFonts.dmSans(
              fontSize: 14,
              color: Colors.black87,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsGrid() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(child: _buildStatCard('18', 'LISTINGS', isNumber: true)),
              const SizedBox(width: 16),
              Expanded(child: _buildStatCard('452', 'SOLD', isNumber: true)),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildStatCard('1.2k', 'FOLLOWERS', isNumber: true),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildStatCard(
                  '',
                  'ECO IMPACT',
                  isNumber: false,
                  iconData: Icons.eco_outlined,
                ), // SVG REMOVED
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(
    String value,
    String label, {
    required bool isNumber,
    IconData? iconData,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          if (isNumber)
            Text(
              value,
              style: GoogleFonts.dmSans(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            )
          else
            Icon(
              iconData ?? Icons.eco,
              size: 28,
              color: const Color(0xFF8B6B42),
            ),
          const SizedBox(height: 4),
          Text(
            label,
            style: GoogleFonts.dmSans(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: Colors.black54,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuList() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        children: [
          _buildMenuItem(Icons.storefront_outlined, 'My Listings'),
          const SizedBox(height: 12),
          _buildMenuItem(Icons.star_outline, 'My Reviews'),
          const SizedBox(height: 12),
          _buildMenuItem(
            Icons.account_balance_wallet_outlined,
            'Account Balance',
            subtitle: '\$1,240.50 Available',
          ),
          const SizedBox(height: 12),
          // LOGOUT BUTTON ADDED HERE
          // LOGOUT BUTTON
          GestureDetector(
            onTap: () async {
              // 1. Await karne se pehle Navigator ka reference save kar lein!
              final navigator = Navigator.of(context);

              try {
                // 2. Sign out call karein
                await _supabase.auth.signOut();
              } catch (e) {
                debugPrint('Logout Error: $e');
              }

              // 3. Saved navigator ke zariye redirect karein (context.mounted check ki zaroorat nahi)
              navigator.pushNamedAndRemoveUntil(
                '/auth_gate', // Ya jo bhi exact string ho aapke AppRoutes.authGate ki
                (route) => false,
              );
            },
            child: _buildMenuItem(
              Icons.logout_outlined,
              'Logout',
              color: Colors.red,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem(
    IconData icon,
    String title, {
    String? subtitle,
    Color color = Colors.black87,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFFF5F5F5),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.dmSans(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: color == Colors.red ? Colors.red : Colors.black,
                  ),
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: GoogleFonts.dmSans(
                      fontSize: 12,
                      color: const Color(0xFF8B6B42),
                    ),
                  ),
                ],
              ],
            ),
          ),
          const Icon(Icons.chevron_right, color: Colors.black54),
        ],
      ),
    );
  }

  Widget _buildRecentActiveListings(String currentUserId) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Recent Active Listings',
                style: GoogleFonts.dmSans(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              Text(
                'View All',
                style: GoogleFonts.dmSans(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF8B6B42),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 260,
          child: StreamBuilder<List<Map<String, dynamic>>>(
            stream: _supabase
                .from('listings')
                .stream(primaryKey: ['id'])
                .eq('seller_id', currentUserId)
                .order('created_at', ascending: false)
                .limit(5), // Latest 5 listings show karega
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }
              if (snapshot.hasError) {
                return const Center(child: Text('Error loading listings'));
              }
              final listings = snapshot.data ?? [];

              if (listings.isEmpty) {
                return const Center(
                  child: Text(
                    'No active listings yet.',
                    style: TextStyle(color: Colors.grey),
                  ),
                );
              }

              return ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 24),
                itemCount: listings.length,
                itemBuilder: (context, index) {
                  final item = listings[index];
                  return Padding(
                    padding: const EdgeInsets.only(right: 16.0),
                    child: _buildProductCard(
                      imageUrl: item['image_url'] ?? '',
                      title: item['title'] ?? 'No Title',
                      price: '\$${item['price'] ?? '0'}',
                      size: 'Size ${item['size'] ?? 'N/A'}',
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildProductCard({
    required String imageUrl,
    required String title,
    required String price,
    required String size,
  }) {
    return Container(
      width: 180,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image
          Expanded(
            child: Stack(
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(16),
                    ),
                    image: imageUrl.isNotEmpty
                        ? DecorationImage(
                            image: NetworkImage(imageUrl),
                            fit: BoxFit.cover,
                          )
                        : null,
                  ),
                  child: imageUrl.isEmpty
                      ? const Center(
                          child: Icon(
                            Icons.image_not_supported,
                            color: Colors.grey,
                          ),
                        )
                      : null,
                ),
                Positioned(
                  top: 10,
                  right: 10,
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.favorite_border,
                      size: 16,
                      color: Colors.black,
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Details
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.dmSans(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  '$price • $size',
                  style: GoogleFonts.dmSans(
                    fontSize: 12,
                    color: Colors.black54,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
