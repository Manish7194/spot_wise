import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = Supabase.instance.client.auth.currentUser;

    // Fallback to email if displayName is null
    String displayName =
        user?.userMetadata?['full_name'] ?? _getUserNameFromEmail(user?.email);

    // Get screen dimensions
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    // Dynamic sizes
    double avatarRadius = screenWidth * 0.08; // Responsive avatar size
    double iconSize = screenWidth * 0.07; // Responsive icon size
    double titleFontSize = screenWidth * 0.08;
    double subtitleFontSize = screenWidth * 0.04;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
      ),
      body: Container(
        color: Colors.black,
        width: screenWidth,
        height: screenHeight,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Display either displayName or name from email
                        Text(
                          displayName,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: titleFontSize,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: screenHeight * 0.01),
                        Row(
                          children: [
                            Icon(Icons.star,
                                color: Colors.white, size: iconSize),
                            SizedBox(width: screenWidth * 0.02),
                            Text(
                              '4.33',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: subtitleFontSize,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  CircleAvatar(
                    radius: avatarRadius,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.person,
                        color: Colors.grey, size: avatarRadius * 0.7),
                  ),
                ],
              ),
              SizedBox(height: screenHeight * 0.04),

              // Profile Options with Responsive Layout
              Wrap(
                alignment: WrapAlignment.spaceBetween,
                spacing: screenWidth * 0.05,
                runSpacing: screenHeight * 0.03,
                children: [
                  _buildProfileOption(
                      Icons.help_outline, 'Help', iconSize, subtitleFontSize),
                  _buildProfileOption(
                      Icons.payment, 'Payment', iconSize, subtitleFontSize),
                  _buildProfileOption(
                      Icons.history, 'Activity', iconSize, subtitleFontSize),
                ],
              ),
              SizedBox(height: screenHeight * 0.05),

              // List items for options
              Expanded(
                child: ListView(
                  children: [
                    _buildListItem(
                      'You have multiple promotions',
                      'We\'ll automatically apply the one that saves you the most.',
                      Icons.local_offer,
                      iconSize,
                      subtitleFontSize,
                    ),
                    _buildListItem(
                      'Privacy check-up',
                      'Take an interactive tour of your privacy settings',
                      Icons.privacy_tip,
                      iconSize,
                      subtitleFontSize,
                    ),
                    _buildListItem(
                      'Estimated CO₂ saved',
                      '0 g',
                      Icons.eco,
                      iconSize,
                      subtitleFontSize,
                    ),
                    _buildListItem(
                      'Invite friends to Park Wise',
                      'Each of you will get discounts on parking.',
                      Icons.group,
                      iconSize,
                      subtitleFontSize,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Extract username from email address if displayName is not available
  String _getUserNameFromEmail(String? email) {
    if (email == null || !email.contains('@')) {
      return 'Guest User'; // Fallback if email is unavailable or invalid
    }
    return email.split('@')[0]; // Return the part before the "@" as username
  }

  // Helper method to build profile options with responsive layout
  Widget _buildProfileOption(
      IconData icon, String title, double iconSize, double fontSize) {
    return Column(
      children: [
        CircleAvatar(
          backgroundColor: Colors.grey[800],
          radius: iconSize,
          child: Icon(icon, color: Colors.white, size: iconSize * 0.8),
        ),
        SizedBox(height: fontSize * 0.5),
        Text(
          title,
          style: TextStyle(
            color: Colors.white,
            fontSize: fontSize,
          ),
        ),
      ],
    );
  }

  // Helper method to build list items with responsive layout
  Widget _buildListItem(String title, String subtitle, IconData icon,
      double iconSize, double fontSize) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(vertical: 8.0),
      leading: CircleAvatar(
        backgroundColor: Colors.grey[800],
        radius: iconSize,
        child: Icon(icon, color: Colors.white, size: iconSize * 0.8),
      ),
      title: Text(
        title,
        style: TextStyle(color: Colors.white, fontSize: fontSize),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(color: Colors.grey, fontSize: fontSize * 0.9),
      ),
      trailing: Icon(Icons.arrow_forward_ios,
          color: Colors.white, size: iconSize * 0.6),
      onTap: () {
        // Handle list item tap
      },
    );
  }
}
