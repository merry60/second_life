import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../widgets/custom_bottom_nav.dart'; // Path verify kar lein

class SellerInventoryScreen extends StatefulWidget {
  const SellerInventoryScreen({super.key});

  @override
  State<SellerInventoryScreen> createState() => _SellerInventoryScreenState();
}

class _SellerInventoryScreenState extends State<SellerInventoryScreen> {
  int _selectedTab = 0; // 0: Active, 1: Sold, 2: Drafts
  final _supabase = Supabase.instance.client;

  @override
  Widget build(BuildContext context) {
    final currentUserId = _supabase.auth.currentUser?.id;

    return Scaffold(
      backgroundColor: const Color(0xFFFAF8F5),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Colors.black),
          onPressed: () {},
        ),
        title: const Text(
          'Pre-loved, Re-lived',
          style: TextStyle(
            color: Colors.black,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Your Inventory',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Managing items across all\nstates.',
                      style: TextStyle(fontSize: 13, color: Colors.black54),
                    ),
                  ],
                ),
                ElevatedButton.icon(
                  onPressed: () =>
                      Navigator.pushNamed(context, '/create_listing'),
                  icon: const Icon(Icons.add, size: 16, color: Colors.white),
                  label: const Text(
                    'New\nListing',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.white,
                      height: 1.1,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 10,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // TABS (Active, Sold, Drafts)
            FutureBuilder<List<Map<String, dynamic>>>(
              future: currentUserId != null
                  ? _supabase
                        .from('listings')
                        .select()
                        .eq('seller_id', currentUserId)
                  : Future.value([]),
              builder: (context, snapshot) {
                final allListings = snapshot.data ?? [];

                final activeCount = allListings
                    .where(
                      (i) => i['status'] == 'active' || i['status'] == null,
                    )
                    .length;
                final soldCount = allListings
                    .where((i) => i['status'] == 'sold')
                    .length;
                final draftCount = allListings
                    .where((i) => i['status'] == 'draft')
                    .length;

                return Column(
                  children: [
                    Row(
                      children: [
                        _buildTabItem('Active', activeCount, 0),
                        const SizedBox(width: 20),
                        _buildTabItem('Sold', soldCount, 1),
                        const SizedBox(width: 20),
                        _buildTabItem('Drafts', draftCount, 2),
                      ],
                    ),
                    const Divider(height: 24, color: Colors.black12),
                  ],
                );
              },
            ),

            // LISTINGS CONTENT
            Expanded(
              child: FutureBuilder<List<Map<String, dynamic>>>(
                future: currentUserId != null
                    ? _supabase
                          .from('listings')
                          .select()
                          .eq('seller_id', currentUserId)
                          .order('created_at', ascending: false)
                    : Future.value([]),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(
                      child: CircularProgressIndicator(color: Colors.black),
                    );
                  }

                  if (snapshot.hasError) {
                    return const Center(
                      child: Text(
                        'Error loading inventory.',
                        style: TextStyle(color: Colors.grey),
                      ),
                    );
                  }

                  final allItems = snapshot.data ?? [];

                  // Tab filtering
                  final filteredItems = allItems.where((item) {
                    final status = item['status'] ?? 'active';
                    if (_selectedTab == 0) return status == 'active';
                    if (_selectedTab == 1) return status == 'sold';
                    if (_selectedTab == 2) return status == 'draft';
                    return true;
                  }).toList();

                  // EMPTY STATES
                  if (filteredItems.isEmpty) {
                    String emptyText = 'No active listings yet.';
                    if (_selectedTab == 1) emptyText = 'No sold items yet.';
                    if (_selectedTab == 2) emptyText = 'No draft listings.';

                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            emptyText,
                            style: const TextStyle(
                              fontSize: 15,
                              color: Colors.black54,
                            ),
                          ),
                          if (_selectedTab == 0) ...[
                            const SizedBox(height: 8),
                            const Text(
                              'Click "+ New Listing" to add one.',
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ],
                      ),
                    );
                  }

                  return ListView.builder(
                    itemCount: filteredItems.length,
                    itemBuilder: (context, index) {
                      final item = filteredItems[index];
                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.grey[200]!),
                        ),
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child:
                                  item['image_url'] != null &&
                                      item['image_url'].toString().isNotEmpty
                                  ? Image.network(
                                      item['image_url'],
                                      width: 60,
                                      height: 60,
                                      fit: BoxFit.cover,
                                    )
                                  : Container(
                                      width: 60,
                                      height: 60,
                                      color: Colors.grey[200],
                                      child: const Icon(Icons.image),
                                    ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item['title'] ?? 'Untitled',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    '\$${item['price'] ?? '0'}',
                                    style: const TextStyle(
                                      color: Colors.black87,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF8B6B42),
        onPressed: () => Navigator.pushNamed(context, '/create_listing'),
        child: const Icon(Icons.add, color: Colors.white, size: 30),
      ),
      bottomNavigationBar: const CustomBottomNav(activeIndex: 1),
    );
  }

  Widget _buildTabItem(String label, int count, int index) {
    final isActive = _selectedTab == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedTab = index),
      child: Row(
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 15,
              fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
              color: isActive ? Colors.black : Colors.black45,
            ),
          ),
          const SizedBox(width: 6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: isActive ? Colors.black : Colors.grey[300],
              shape: BoxShape.circle,
            ),
            child: Text(
              '$count',
              style: TextStyle(
                fontSize: 11,
                color: isActive ? Colors.white : Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
