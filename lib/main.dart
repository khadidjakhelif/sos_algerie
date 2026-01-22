import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool _hasPermissions = false;

  @override
  void initState() {
    super.initState();
    _checkPermissions();
  }

  Future<void> _checkPermissions() async {
    // Demande permissions pour Android
    final status = await [
      Permission.sms,
      Permission.location,
      Permission.phone,
    ].request();

    setState(() {
      _hasPermissions = status.values.every((s) => s.isGranted);
    });
  }

  void _handleSOS() async {
    if (!_hasPermissions) {
      await _checkPermissions();
      return;
    }
    
    print('🚨 URGENCE MOBILE !');
    // Ici : GPS + SMS + Appel secours
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // BOUTON SOS
          Center(
            child: GestureDetector(
              onTap: _handleSOS,
              child: Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _hasPermissions ? Colors.red[900] : Colors.grey[700],
                  boxShadow: [
                    BoxShadow(
                      color: (_hasPermissions ? Colors.red[800]! : Colors.grey[600]!).withOpacity(0.8),
                      blurRadius: 30,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'SOS',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 52,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'نجدة',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 26,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Icon(
                        _hasPermissions ? Icons.check_circle : Icons.warning,
                        color: _hasPermissions ? Colors.green : Colors.orange,
                        size: 24,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // STATUT PERMISSIONS
          Positioned(
            top: 50,
            left: 20,
            right: 20,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(
                  _hasPermissions ? Icons.security : Icons.security_outlined,
                  color: _hasPermissions ? Colors.green : Colors.orange,
                ),
                Text(
                  _hasPermissions ? 'PRÊT' : 'PERMISSIONS REQUISES',
                  style: TextStyle(
                    color: _hasPermissions ? Colors.green : Colors.orange,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.settings, color: Colors.white),
                  onPressed: _checkPermissions,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}