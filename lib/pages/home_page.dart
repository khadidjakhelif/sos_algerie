import 'dart:async';
import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'setting_page.dart';

class SOSAlgerieApp extends StatelessWidget {
  const SOSAlgerieApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SOS Algérie',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0a0505),
        fontFamily: 'Lexend',
      ),
      home: const SOSHomePage(),
    );
  }
}

class SOSHomePage extends StatefulWidget {
  const SOSHomePage({Key? key}) : super(key: key);

  @override
  State<SOSHomePage> createState() => _SOSHomePageState();
}

class _SOSHomePageState extends State<SOSHomePage>
    with SingleTickerProviderStateMixin {
  bool isPressed = false;
  Timer? _pressTimer;
  double _progressValue = 0.0;
  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pressTimer?.cancel();
    _pulseController.dispose();
    super.dispose();
  }

  void _onSOSButtonPressed() {
    setState(() {
      isPressed = true;
      _progressValue = 0.0;
    });

    const totalDuration = 3000; // 3 seconds
    const updateInterval = 50; // Update every 50ms
    const increment = updateInterval / totalDuration;

    _pressTimer = Timer.periodic(
      const Duration(milliseconds: updateInterval),
          (timer) {
        setState(() {
          _progressValue += increment;
          if (_progressValue >= 1.0) {
            _progressValue = 1.0;
            _triggerEmergencyCall();
            timer.cancel();
          }
        });
      },
    );
  }

  void _onSOSButtonReleased() {
    _pressTimer?.cancel();
    setState(() {
      isPressed = false;
      _progressValue = 0.0;
    });
  }

  void _triggerEmergencyCall() {
    // Show confirmation dialog
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1a0c0c),
        title: const Text(
          'Appel d\'urgence',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        content: const Text(
          'Appel des services d\'urgence en cours...',
          style: TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              setState(() {
                isPressed = false;
                _progressValue = 0.0;
              });
            },
            child: const Text(
              'Annuler',
              style: TextStyle(color: Color(0xFFf20d0d)),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Header
            _buildHeader(),

            // Main Content
            Expanded(
              child: _buildMainContent(),
            ),

            // Footer
            _buildFooter(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              AnimatedBuilder(
                animation: _pulseController,
                builder: (context, child) {
                  return Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: Colors.green
                          .withOpacity(0.5 + _pulseController.value * 0.5),
                      shape: BoxShape.circle,
                    ),
                  );
                },
              ),
              const SizedBox(width: 8),
              const Text(
                'EN LIGNE',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2.0,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
          IconButton(
            icon: const Icon(Icons.settings, color: Colors.grey),
            iconSize: 30,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const SettingsPage(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildMainContent() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // SOS Button with circular progress
          SizedBox(
            width: 320,
            height: 320,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Background circle
                CustomPaint(
                  size: const Size(340, 340),
                  painter: CircularProgressPainter(
                    progress: _progressValue,
                    backgroundColor: const Color(0xFF231010),
                    progressColor: const Color(0xFFf20d0d).withOpacity(0.2),
                  ),
                ),
                // SOS Button
                GestureDetector(
                  onTapDown: (_) => _onSOSButtonPressed(),
                  onTapUp: (_) => _onSOSButtonReleased(),
                  onTapCancel: _onSOSButtonReleased,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 100),
                    width: 256,
                    height: 256,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: const Color(0xFFf20d0d),
                      boxShadow: isPressed
                          ? [
                        const BoxShadow(
                          color: Color(0xFFb30a0a),
                          offset: Offset(0, 4),
                          blurRadius: 0,
                          spreadRadius: 0,
                        ),
                        BoxShadow(
                          color: Colors.black.withOpacity(0.5),
                          offset: const Offset(0, 10),
                          blurRadius: 15,
                          spreadRadius: 0,
                        ),
                      ]
                          : [
                        const BoxShadow(
                          color: Color(0xFFb30a0a),
                          offset: Offset(0, 12),
                          blurRadius: 0,
                          spreadRadius: 0,
                        ),
                        BoxShadow(
                          color: Colors.black.withOpacity(0.6),
                          offset: const Offset(0, 20),
                          blurRadius: 30,
                          spreadRadius: 0,
                        ),
                      ],
                    ),
                    transform:
                    Matrix4.translationValues(0, isPressed ? 8 : 0, 0),
                    child: const Center(
                      child: Text(
                        'SOS',
                        style: TextStyle(
                          fontSize: 70,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                          letterSpacing: -2,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 80),

          // Instructions
          const Column(
            children: [
              Text(
                'Maintenez 3 secondes',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: -0.5,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'APPEL D\'URGENCE ALGÉRIE',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey,
                  letterSpacing: 3.0,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFooter() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 48, top: 16, left: 24, right: 24),
      child: Column(
        children: [
          // Microphone button
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFF1a0c0c),
              border: Border.all(
                color: Colors.white.withOpacity(0.05),
                width: 1,
              ),
            ),
            child: IconButton(
              icon: const Icon(Icons.mic, color: Colors.grey),
              iconSize: 24,
              onPressed: () {
                // Microphone action
              },
            ),
          ),

          const SizedBox(height: 32),

          // Location indicator
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFF1a0c0c).withOpacity(0.5),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: Colors.white.withOpacity(0.05),
                width: 1,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.location_on,
                  color: Color(0xFFf20d0d),
                  size: 14,
                ),
                const SizedBox(width: 8),
                Text(
                  'ALGER, DZ • GPS ACTIF',
                  style: TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2.0,
                    color: Colors.grey[600],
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

class CircularProgressPainter extends CustomPainter {
  final double progress;
  final Color backgroundColor;
  final Color progressColor;

  CircularProgressPainter({
    required this.progress,
    required this.backgroundColor,
    required this.progressColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 10;

    // Background circle
    final backgroundPaint = Paint()
      ..color = backgroundColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6;

    canvas.drawCircle(center, radius, backgroundPaint);

    // Progress arc
    final progressPaint = Paint()
      ..color = progressColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 8
      ..strokeCap = StrokeCap.round;

    const startAngle = -90 * 3.14159 / 180; // Start from top
    final sweepAngle = 2 * 3.14159 * progress;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngle,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(CircularProgressPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}