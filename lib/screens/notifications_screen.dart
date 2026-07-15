import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/custom_bottom_nav.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(
        textTheme: GoogleFonts.dmSansTextTheme(
          Theme.of(context).textTheme,
        ),
      ),
      child: Scaffold(
        backgroundColor: const Color(0xFFF8F9FA), // Slightly grey/off-white background
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
          title: Text(
            'Notifications',
            style: GoogleFonts.dmSans(
              color: Colors.black,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.more_vert, color: Colors.black),
              onPressed: () {},
            ),
          ],
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              // Filter Chips
              SizedBox(
                height: 40,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  children: [
                    _buildFilterChip('All', isActive: true),
                    const SizedBox(width: 8),
                    _buildFilterChip('Messages'),
                    const SizedBox(width: 8),
                    _buildFilterChip('Orders'),
                    const SizedBox(width: 8),
                    _buildFilterChip('Reviews'),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              // Notification List
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Item 1: New Message
                    _buildNotificationCard(
                      leading: const CircleAvatar(
                        radius: 24,
                        backgroundImage: AssetImage('assets/images/notification_avatar_1.png'),
                        backgroundColor: Colors.transparent,
                      ),
                      title: 'New Message',
                      time: '2h ago',
                      hasUnreadDot: true,
                      body: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text.rich(
                            TextSpan(
                              children: [
                                TextSpan(
                                  text: 'Anna S. ',
                                  style: GoogleFonts.dmSans(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black87,
                                    fontSize: 15,
                                  ),
                                ),
                                TextSpan(
                                  text: 'sent a photo',
                                  style: GoogleFonts.dmSans(
                                    color: Colors.black87,
                                    fontSize: 15,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 12),
                          Container(
                            width: 80,
                            height: 80,
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.blueAccent), // Mimicking the selection border in screenshot
                              image: const DecorationImage(
                                image: AssetImage('assets/images/notification_scarf.png'),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    
                    // Item 2: Order Update
                    _buildNotificationCard(
                      leading: Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFECCC), // Light orange background
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.local_shipping_outlined,
                          color: Colors.black87,
                        ),
                      ),
                      title: 'Order Update',
                      time: '5h ago',
                      hasUnreadDot: true,
                      body: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text.rich(
                            TextSpan(
                              children: [
                                TextSpan(
                                  text: 'Your ',
                                  style: GoogleFonts.dmSans(
                                    color: Colors.black54,
                                    fontSize: 15,
                                  ),
                                ),
                                TextSpan(
                                  text: 'vintage trench ',
                                  style: GoogleFonts.dmSans(
                                    color: Colors.black87,
                                    fontSize: 15,
                                  ),
                                ),
                                TextSpan(
                                  text: 'has\nbeen shipped!',
                                  style: GoogleFonts.dmSans(
                                    color: Colors.black54,
                                    fontSize: 15,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.black87),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              'Track Package',
                              style: GoogleFonts.dmSans(
                                fontWeight: FontWeight.w500,
                                color: Colors.black87,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Item 3: Review Alert
                    _buildNotificationCard(
                      leading: const CircleAvatar(
                        radius: 24,
                        backgroundImage: AssetImage('assets/images/notification_avatar_2.png'),
                        backgroundColor: Colors.transparent,
                      ),
                      title: 'Review Alert',
                      time: 'Yesterday',
                      hasUnreadDot: false,
                      body: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text.rich(
                            TextSpan(
                              children: [
                                TextSpan(
                                  text: 'Elena T. ',
                                  style: GoogleFonts.dmSans(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black87,
                                    fontSize: 15,
                                  ),
                                ),
                                TextSpan(
                                  text: 'left you a 5-star\nreview.',
                                  style: GoogleFonts.dmSans(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black54,
                                    fontSize: 15,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: List.generate(
                              5,
                              (index) => const Padding(
                                padding: EdgeInsets.only(right: 4.0),
                                child: Icon(
                                  Icons.star,
                                  size: 14,
                                  color: Color(0xFFDEC386), // Light brown/gold star
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Section Title
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      child: Text(
                        'Earlier this week',
                        style: GoogleFonts.dmSans(
                          fontSize: 14,
                          color: Colors.black54,
                        ),
                      ),
                    ),

                    // Item 4: Price Drop
                    _buildNotificationCard(
                      leading: Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: const Color(0xFFEEEEEE), // Light grey background
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.local_offer_outlined,
                          color: Colors.black54,
                        ),
                      ),
                      title: 'Price Drop',
                      time: '3d ago',
                      hasUnreadDot: false,
                      body: Text(
                        'An item in your wishlist\nCashmere Sweater just\ndropped in price!',
                        style: GoogleFonts.dmSans(
                          color: Colors.black54,
                          fontSize: 15,
                          height: 1.4,
                        ),
                      ),
                    ),
                    
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: const CustomBottomNav(activeIndex: 0),
      ),
    );
  }

  Widget _buildFilterChip(String label, {bool isActive = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: isActive ? Colors.black : const Color(0xFFF0F0F0),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: GoogleFonts.dmSans(
          color: isActive ? Colors.white : Colors.black54,
          fontSize: 14,
          fontWeight: isActive ? FontWeight.w500 : FontWeight.normal,
        ),
      ),
    );
  }

  Widget _buildNotificationCard({
    required Widget leading,
    required String title,
    required String time,
    required bool hasUnreadDot,
    required Widget body,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          leading,
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      title,
                      style: GoogleFonts.dmSans(
                        fontSize: 14,
                        color: Colors.black87,
                      ),
                    ),
                    Row(
                      children: [
                        Text(
                          time,
                          style: GoogleFonts.dmSans(
                            fontSize: 13,
                            color: Colors.black38,
                          ),
                        ),
                        if (hasUnreadDot) ...[
                          const SizedBox(width: 12),
                          Container(
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(
                              color: Color(0xFF8B6B42),
                              shape: BoxShape.circle,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                body,
              ],
            ),
          ),
        ],
      ),
    );
  }
}
