import 'package:flutter/material.dart';

import 'home_page.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({Key? key}) : super(key: key);

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool isDarkMode = true;
  String selectedLanguage = 'Français (FR)';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A0A0A),
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.red, size: 28),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const SOSHomePage(),
              ),
            );
          },
        ),
        title: const Text(
          'Settings & Preferences',
          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // APP SETTINGS Section
              const SectionHeader(title: 'APP SETTINGS'),
              const SizedBox(height: 12),

              SettingsCard(
                children: [
                  SettingsTile(
                    icon: Icons.translate,
                    iconColor: Colors.red,
                    title: 'Language',
                    subtitle: 'Select (Français / العربية)',
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          selectedLanguage,
                          style: const TextStyle(color: Colors.white70),
                        ),
                        const SizedBox(width: 8),
                        const Icon(Icons.chevron_right, color: Colors.white54),
                      ],
                    ),
                    onTap: () {},
                  ),
                  const Divider(color: Color(0xFF2A1A1A), height: 1),
                  SettingsTile(
                    icon: Icons.nightlight_round,
                    iconColor: Colors.red,
                    title: 'Dark Mode',
                    trailing: Switch(
                      value: isDarkMode,
                      onChanged: (value) {
                        setState(() {
                          isDarkMode = value;
                        });
                      },
                      activeColor: Colors.white,
                      activeTrackColor: Colors.blue.shade700,
                      inactiveThumbColor: Colors.white,
                      inactiveTrackColor: Colors.grey.shade700,
                    ),
                    onTap: () {},
                  ),
                ],
              ),

              const SizedBox(height: 32),

              // PRIVACY & SAFETY Section
              const SectionHeader(title: 'PRIVACY & SAFETY'),
              const SizedBox(height: 12),

              SettingsCard(
                children: [
                  SettingsTile(
                    icon: Icons.history,
                    iconColor: Colors.red,
                    title: 'Emergency History',
                    subtitle: 'Logs of past SOS alerts',
                    trailing: const Icon(Icons.chevron_right, color: Colors.white54),
                    onTap: () {},
                  ),
                  const Divider(color: Color(0xFF2A1A1A), height: 1),
                  SettingsTile(
                    icon: Icons.lock,
                    iconColor: Colors.red,
                    title: 'Permissions',
                    subtitle: 'Location, Camera, Microphone',
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.green.shade700,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Text(
                            'ALL ACTIVE',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Icon(Icons.chevron_right, color: Colors.white54),
                      ],
                    ),
                    onTap: () {},
                  ),
                ],
              ),

              const SizedBox(height: 32),

              // SUPPORT & ABOUT Section
              const SectionHeader(title: 'SUPPORT & ABOUT'),
              const SizedBox(height: 12),

              SettingsCard(
                children: [
                  SettingsTile(
                    icon: Icons.privacy_tip_outlined,
                    iconColor: Colors.grey,
                    title: 'Privacy Policy',
                    trailing: const Icon(Icons.open_in_new, color: Colors.white54),
                    onTap: () {},
                  ),
                  const Divider(color: Color(0xFF2A1A1A), height: 1),
                  SettingsTile(
                    icon: Icons.info_outline,
                    iconColor: Colors.grey,
                    title: 'About SOS Algérie',
                    trailing: const Text(
                      'v1.2.4',
                      style: TextStyle(color: Colors.white54),
                    ),
                    onTap: () {},
                  ),
                ],
              ),

              const SizedBox(height: 32),

              // Sign Out Button
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.logout, color: Colors.white),
                      SizedBox(width: 12),
                      Text(
                        'Sign Out',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Footer Text
              const Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24.0),
                  child: Text(
                    'Designed for critical emergency assistance. All data is encrypted locally.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white38,
                      fontSize: 12,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}

class SectionHeader extends StatelessWidget {
  final String title;

  const SectionHeader({Key? key, required this.title}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        color: Colors.white54,
        fontSize: 13,
        fontWeight: FontWeight.w600,
        letterSpacing: 1.2,
      ),
    );
  }
}

class SettingsCard extends StatelessWidget {
  final List<Widget> children;

  const SettingsCard({Key? key, required this.children}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF2A1515),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: children,
      ),
    );
  }
}

class SettingsTile extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback onTap;

  const SettingsTile({
    Key? key,
    required this.icon,
    required this.iconColor,
    required this.title,
    this.subtitle,
    this.trailing,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: const Color(0xFF3A2020),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: iconColor, size: 28),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      subtitle!,
                      style: const TextStyle(
                        color: Colors.white54,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            if (trailing != null) trailing!,
          ],
        ),
      ),
    );
  }
}