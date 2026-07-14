import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        toolbarHeight: 20, // Keep minimal spacing at top
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildProfileHeader(),
            const SizedBox(height: 24),
            
            _buildSectionTitle('ACCOUNT'),
            _buildSectionCard(
              children: [
                _buildListTile(
                  icon: Icons.mail_outline,
                  title: 'Email',
                  trailingText: 'alex.r@example.com',
                  showChevron: true,
                ),
                _buildDivider(),
                _buildListTile(
                  icon: Icons.lock_outline,
                  title: 'Password',
                  showChevron: true,
                ),
                _buildDivider(),
                _buildListTile(
                  icon: Icons.payments_outlined,
                  title: 'Payments',
                  showChevron: true,
                ),
              ],
            ),
            const SizedBox(height: 24),

            _buildSectionTitle('NOTIFICATIONS'),
            _buildSectionCard(
              children: [
                _buildListTile(
                  icon: Icons.notifications_none_outlined,
                  title: 'Push Notifications',
                  trailingWidget: _buildSwitch(true),
                ),
                _buildDivider(),
                _buildListTile(
                  icon: Icons.alternate_email,
                  title: 'Email Notifications',
                  trailingWidget: _buildSwitch(false),
                ),
              ],
            ),
            const SizedBox(height: 24),

            _buildSectionTitle('PRIVACY'),
            _buildSectionCard(
              children: [
                _buildListTile(
                  icon: Icons.visibility_outlined,
                  title: 'Public Profile',
                  showChevron: true,
                ),
                _buildDivider(),
                _buildListTile(
                  icon: Icons.block_outlined,
                  title: 'Blocked Users',
                  showChevron: true,
                ),
              ],
            ),
            const SizedBox(height: 24),

            _buildSectionTitle('SUPPORT'),
            _buildSectionCard(
              children: [
                _buildListTile(
                  icon: Icons.help_outline,
                  title: 'Help Center',
                  showChevron: true,
                ),
                _buildDivider(),
                _buildListTile(
                  icon: Icons.description_outlined,
                  title: 'Terms of Service',
                  showChevron: true,
                ),
              ],
            ),
            const SizedBox(height: 32),

            // Logout Button
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFC62828), // Deep Red
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                elevation: 0,
              ),
              child: Text(
                'Logout',
                style: GoogleFonts.dmSans(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Version Footer
            Center(
              child: Text(
                'Version 2.4.1 (Stable)',
                style: GoogleFonts.dmSans(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 30,
            backgroundImage: AssetImage('assets/images/notification_avatar_1.png'), // Placeholder using existing asset
            backgroundColor: Colors.transparent,
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Alex Rivera',
                style: GoogleFonts.dmSans(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Sustainable curator since 2022',
                style: GoogleFonts.dmSans(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, left: 4),
      child: Text(
        title,
        style: GoogleFonts.dmSans(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.2,
          color: Colors.grey[600],
        ),
      ),
    );
  }

  Widget _buildSectionCard({required List<Widget> children}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Column(
        children: children,
      ),
    );
  }

  Widget _buildListTile({
    required IconData icon,
    required String title,
    String? trailingText,
    bool showChevron = false,
    Widget? trailingWidget,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF755C41), size: 22),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              title,
              style: GoogleFonts.dmSans(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
          ),
          if (trailingText != null) ...[
            Text(
              trailingText,
              style: GoogleFonts.dmSans(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(width: 8),
          ],
          if (trailingWidget != null) trailingWidget,
          if (showChevron)
            Icon(Icons.chevron_right, color: Colors.grey[400], size: 20),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return Divider(
      height: 1,
      thickness: 1,
      color: Colors.grey[200],
      indent: 16,
      endIndent: 16,
    );
  }

  Widget _buildSwitch(bool value) {
    return SizedBox(
      height: 24, // Keep switch bounded
      child: Switch(
        value: value,
        onChanged: (val) {},
        activeColor: Colors.black,
        activeTrackColor: Colors.black,
        inactiveThumbColor: Colors.white,
        inactiveTrackColor: Colors.grey[300],
        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
    );
  }
}
