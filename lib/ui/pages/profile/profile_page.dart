import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('My Account'),
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Profile Header
            Container(
              padding: const EdgeInsets.all(24),
              child: Row(
                children: [
                  Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      color: const Color(0xFF7DD3C0).withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.person,
                        size: 40,
                        color: Color(0xFF7DD3C0),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'User Name',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '+91 9876543210',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.edit_outlined),
                    onPressed: () {},
                    color: const Color(0xFF7DD3C0),
                  ),
                ],
              ),
            ),
            Divider(color: Colors.grey[200], thickness: 8),
            // Account Section
            _buildSection(
              'Account',
              [
                _buildMenuItem(
                  Icons.location_on_outlined,
                  'Saved Addresses',
                  () {},
                ),
                _buildMenuItem(
                  Icons.wallet_outlined,
                  'Wallet',
                  () {},
                  subtitle: '₹0',
                ),
                _buildMenuItem(
                  Icons.local_offer_outlined,
                  'My Coupons',
                  () {},
                ),
              ],
            ),
            Divider(color: Colors.grey[200], thickness: 8),
            // Settings Section
            _buildSection(
              'Settings',
              [
                _buildMenuItem(
                  Icons.notifications_outlined,
                  'Notifications',
                  () {},
                ),
                _buildMenuItem(
                  Icons.language_outlined,
                  'Language',
                  () {},
                  subtitle: 'English',
                ),
                _buildMenuItem(
                  Icons.dark_mode_outlined,
                  'Dark Mode',
                  () {},
                  trailing: Switch(
                    value: false,
                    onChanged: (val) {},
                    activeColor: const Color(0xFF7DD3C0),
                  ),
                ),
              ],
            ),
            Divider(color: Colors.grey[200], thickness: 8),
            // Support Section
            _buildSection(
              'Support',
              [
                _buildMenuItem(
                  Icons.help_outline,
                  'Help & Support',
                  () {},
                ),
                _buildMenuItem(
                  Icons.star_outline,
                  'Rate Us',
                  () {},
                ),
                _buildMenuItem(
                  Icons.share_outlined,
                  'Share App',
                  () {},
                ),
                _buildMenuItem(
                  Icons.info_outline,
                  'About',
                  () {},
                ),
              ],
            ),
            Divider(color: Colors.grey[200], thickness: 8),
            // Logout
            Padding(
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: OutlinedButton(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: const Text('Logout'),
                        content: const Text('Are you sure you want to logout?'),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('Cancel'),
                          ),
                          TextButton(
                            onPressed: () {
                              // TODO: Implement logout
                              Navigator.pop(context);
                            },
                            child: const Text(
                              'Logout',
                              style: TextStyle(color: Colors.red),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.red,
                    side: const BorderSide(color: Colors.red),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Logout',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, List<Widget> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
        ),
        ...items,
      ],
    );
  }

  Widget _buildMenuItem(
    IconData icon,
    String title,
    VoidCallback onTap, {
    String? subtitle,
    Widget? trailing,
  }) {
    return ListTile(
      leading: Icon(icon, color: Colors.black87),
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 15,
          color: Colors.black87,
        ),
      ),
      trailing: trailing ??
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (subtitle != null)
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
              const SizedBox(width: 4),
              Icon(Icons.chevron_right, color: Colors.grey[400]),
            ],
          ),
      onTap: onTap,
    );
  }
}