import 'package:flutter/material.dart';

class UserScreen extends StatelessWidget {
  const UserScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Profile Header Section
            Container(
              padding: const EdgeInsets.only(top: 60, bottom: 30),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.blue[400]!, Colors.blue[600]!],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                children: [
                  // Profile Picture
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(60),
                    ),
                    child: CircleAvatar(
                      radius: 50,
                      backgroundColor: Colors.grey[300],
                      child: Icon(
                        Icons.person,
                        size: 50,
                        color: Colors.grey[600],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  // User Name & Email
                  const Text(
                    'Raees Irfan',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'gmraeesirfan@gmail.com',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 20),
                  
                  // Quick Stats
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildStatCard('Orders', '12'),
                      _buildStatCard('Wishlist', '24'),
                      _buildStatCard('Reviews', '8'),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Menu Options
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  // Account Section
                  _buildSectionHeader('Account'),
                  _buildMenuCard([
                    _buildMenuItem(
                      Icons.person_outline,
                      'Edit Profile',
                      'Update your personal information',
                      () => _navigateToEditProfile(context),
                    ),
                    _buildMenuItem(
                      Icons.location_on_outlined,
                      'Manage Addresses',
                      'Add or edit delivery addresses',
                      () => _navigateToAddresses(context),
                    ),
                    _buildMenuItem(
                      Icons.payment_outlined,
                      'Payment Methods',
                      'Manage your payment options',
                      () => _navigateToPayments(context),
                    ),
                  ]),

                  const SizedBox(height: 20),

                  // Orders Section
                  _buildSectionHeader('Orders & Shopping'),
                  _buildMenuCard([
                    _buildMenuItem(
                      Icons.shopping_bag_outlined,
                      'My Orders',
                      'Track and manage your orders',
                      () => _navigateToOrders(context),
                    ),
                    _buildMenuItem(
                      Icons.favorite_border,
                      'Wishlist',
                      'View your saved items',
                      () => _navigateToWishlist(context),
                    ),
                    _buildMenuItem(
                      Icons.shopping_cart_outlined,
                      'My Cart',
                      'Items ready for checkout',
                      () => _navigateToCart(context),
                    ),
                    _buildMenuItem(
                      Icons.history,
                      'Order History',
                      'View all your past purchases',
                      () => _navigateToHistory(context),
                    ),
                  ]),

                  const SizedBox(height: 20),

                  // Support Section
                  _buildSectionHeader('Support & Settings'),
                  _buildMenuCard([
                    _buildMenuItem(
                      Icons.help_outline,
                      'Help & Support',
                      'Get help with your account',
                      () => _navigateToSupport(context),
                    ),
                    _buildMenuItem(
                      Icons.star_outline,
                      'Rate Our App',
                      'Share your feedback',
                      () => _showRateDialog(context),
                    ),
                    _buildMenuItem(
                      Icons.notifications_outlined,
                      'Notifications',
                      'Manage notification preferences',
                      () => _navigateToNotifications(context),
                    ),
                    _buildMenuItem(
                      Icons.security_outlined,
                      'Privacy & Security',
                      'Manage your privacy settings',
                      () => _navigateToPrivacy(context),
                    ),
                  ]),

                  const SizedBox(height: 20),

                  // Legal Section
                  _buildSectionHeader('Legal'),
                  _buildMenuCard([
                    _buildMenuItem(
                      Icons.description_outlined,
                      'Terms of Service',
                      'Read our terms and conditions',
                      () => _navigateToTerms(context),
                    ),
                    _buildMenuItem(
                      Icons.privacy_tip_outlined,
                      'Privacy Policy',
                      'Learn about data usage',
                      () => _navigateToPrivacyPolicy(context),
                    ),
                  ]),

                  const SizedBox(height: 30),

                  // Logout Button
                  Container(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => _showLogoutDialog(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red[400],
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 2,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Icon(Icons.logout),
                          SizedBox(width: 8),
                          Text(
                            'Logout',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  // App Version
                  Text(
                    'Version 1.0.0',
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 12,
                    ),
                  ),

                  const SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          title,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.grey[800],
          ),
        ),
      ),
    );
  }

  Widget _buildMenuCard(List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(children: children),
    );
  }

  Widget _buildMenuItem(IconData icon, String title, String subtitle, VoidCallback onTap) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.blue.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          icon,
          color: Colors.blue[600],
          size: 22,
        ),
      ),
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(
          fontSize: 12,
          color: Colors.grey[600],
        ),
      ),
      trailing: Icon(
        Icons.arrow_forward_ios,
        size: 16,
        color: Colors.grey[400],
      ),
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
    );
  }

  // Navigation Methods
  void _navigateToEditProfile(BuildContext context) {
    _showComingSoonDialog(context, 'Edit Profile');
  }

  void _navigateToAddresses(BuildContext context) {
    _showComingSoonDialog(context, 'Manage Addresses');
  }

  void _navigateToPayments(BuildContext context) {
    _showComingSoonDialog(context, 'Payment Methods');
  }

  void _navigateToOrders(BuildContext context) {
    _showComingSoonDialog(context, 'My Orders');
  }

  void _navigateToWishlist(BuildContext context) {
    _showComingSoonDialog(context, 'Wishlist');
  }

  void _navigateToCart(BuildContext context) {
    _showComingSoonDialog(context, 'My Cart');
  }

  void _navigateToHistory(BuildContext context) {
    _showComingSoonDialog(context, 'Order History');
  }

  void _navigateToSupport(BuildContext context) {
    _showComingSoonDialog(context, 'Help & Support');
  }

  void _navigateToNotifications(BuildContext context) {
    _showComingSoonDialog(context, 'Notifications');
  }

  void _navigateToPrivacy(BuildContext context) {
    _showComingSoonDialog(context, 'Privacy & Security');
  }

  void _navigateToTerms(BuildContext context) {
    _showComingSoonDialog(context, 'Terms of Service');
  }

  void _navigateToPrivacyPolicy(BuildContext context) {
    _showComingSoonDialog(context, 'Privacy Policy');
  }

  void _showRateDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Rate Our App'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('How would you rate your experience?'),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(5, (index) {
                return IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                    _showThankYouDialog(context);
                  },
                  icon: Icon(
                    Icons.star,
                    color: Colors.amber,
                    size: 30,
                  ),
                );
              }),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
        ],
      ),
    );
  }

  void _showThankYouDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Thank You!'),
        content: const Text('We appreciate your feedback!'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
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
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              // Implement logout functionality
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Logged out successfully!')),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Logout', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _showComingSoonDialog(BuildContext context, String feature) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(feature),
        content: const Text('This feature is coming soon!'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}