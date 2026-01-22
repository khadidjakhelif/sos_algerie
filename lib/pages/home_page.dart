import 'package:flutter/material.dart';
import 'emergency_page.dart'; // ✅ IMPORTANT

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool _isPressed = false;

  void _handleSOS() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const EmergencyPage()),
    );
  }

  void _showMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.black,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Container(
                width: 40,
                height: 5,
                decoration: BoxDecoration(
                  color: Colors.grey[700],
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'MENU',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 25),
              _buildMenuItem(Icons.contacts, 'Gestion des contacts'),
              _buildMenuItem(Icons.language, 'Langue'),
              _buildMenuItem(Icons.info_outline, 'À propos'),
              _buildMenuItem(Icons.history, 'Historique'),
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  Widget _buildMenuItem(IconData icon, String text) {
    return ListTile(
      leading: Icon(icon, color: Colors.white70),
      title: Text(
        text,
        style: const TextStyle(color: Colors.white, fontSize: 16),
      ),
      trailing: const Icon(Icons.chevron_right, color: Colors.white54),
      onTap: () {
        Navigator.pop(context);
        debugPrint('📱 Option sélectionnée: $text');
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    List<BoxShadow> buttonShadows = [
      BoxShadow(
        color: Colors.red[900]!.withOpacity(0.8),
        blurRadius: 35,
        spreadRadius: 8,
        offset: const Offset(0, 15),
      ),
      BoxShadow(
        color: Colors.red[300]!.withOpacity(0.4),
        blurRadius: 20,
        spreadRadius: -5,
        offset: const Offset(0, -8),
      ),
    ];

    if (_isPressed) {
      buttonShadows.add(
        BoxShadow(
          color: Colors.black.withOpacity(0.6),
          blurRadius: 15,
          offset: const Offset(0, 10),
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: <Widget>[
          Center(
            child: GestureDetector(
              onTapDown: (_) => setState(() => _isPressed = true),
              onTapUp: (_) {
                setState(() => _isPressed = false);
                _handleSOS();
              },
              onTapCancel: () => setState(() => _isPressed = false),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 100),
                width: 220,
                height: 220,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const RadialGradient(
                    colors: [
                      Color(0xFFFF5252),
                      Color(0xFFD32F2F),
                      Color(0xFFB71C1C),
                    ],
                    stops: [0.1, 0.6, 1.0],
                  ),
                  boxShadow: buttonShadows,
                ),
                child: const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'SOS',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 58,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 2.0,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        'نجدة',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 26,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          Positioned(
            top: MediaQuery.of(context).padding.top + 15,
            right: 20,
            child: IconButton(
              icon: Icon(
                Icons.menu_rounded,
                color: Colors.white.withOpacity(0.9),
                size: 32,
              ),
              onPressed: () => _showMenu(context),
            ),
          ),
        ],
      ),
    );
  }
}
