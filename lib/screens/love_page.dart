import 'dart:math';
import 'package:flutter/material.dart';

class LovePage extends StatefulWidget {
  const LovePage({super.key});

  @override
  State<LovePage> createState() => _LovePageState();
}

class _LovePageState extends State<LovePage>
    with SingleTickerProviderStateMixin {
  bool _showHearts = true;

  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(milliseconds: 1600), () {
      if (mounted) {
        setState(() {
          _showHearts = false;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    final horizontalPadding = screenWidth < 360 ? 16.0 : 24.0;
    final logoSize = screenWidth < 360 ? 110.0 : 140.0;
    final titleSize = screenWidth < 360 ? 22.0 : 26.0;
    final bodyTextSize = screenWidth < 360 ? 14.0 : 16.0;

    return Scaffold(
      body: Stack(
        children: [
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFFFF1F5), Color(0xFFFFE4EC)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: SafeArea(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    child: Padding(
                      padding: EdgeInsets.all(horizontalPadding),
                      child: Column(
                        children: [
                          Align(
                            alignment: Alignment.centerLeft,
                            child: IconButton(
                              icon: const Icon(Icons.arrow_back_ios_new),
                              onPressed: () => Navigator.pop(context),
                            ),
                          ),

                          const SizedBox(height: 16),

                          ClipOval(
                            child: Image.asset(
                              'assets/images/IMG_7090.jpg',
                              width: logoSize,
                              height: logoSize,
                              fit: BoxFit.cover,
                            ),
                          ),

                          const SizedBox(height: 20),

                          Text(
                            "Thank You For Be With Me",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: titleSize,
                              fontWeight: FontWeight.w600,
                            ),
                          ),

                          const SizedBox(height: 24),

                          Container(
                            constraints: BoxConstraints(
                              minHeight: screenHeight * 0.45,
                            ),
                            padding: const EdgeInsets.all(26),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(28),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.pink.withOpacity(0.18),
                                  blurRadius: 24,
                                  offset: const Offset(0, 12),
                                ),
                              ],
                            ),
                            child: SingleChildScrollView(
                              child: Text(
                                "You are the most beautiful and extraordinary moment of my life.\n\n"
                                "I don’t know why, but when you are with me,\n"
                                "I feel safe in a way words can’t fully explain.\n"
                                "Even in silence, my heart knows — you are beside me.\n\n"
                                "Whenever my crown began to shake,\n"
                                "whenever I started losing faith in myself,\n"
                                "you were the one who gently fixed it again.\n\n"
                                "And after everything, if you still believe in me,\n"
                                "then I promise you this, I will win… for us.\n\n"
                                "Thank you Priyanka Adhikary for choosing me.\n"
                                "You are the greatest achievement of my life. 💕",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: bodyTextSize,
                                  height: 1.6,
                                  color: Colors.black87,
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(height: 18),

                          const Text(
                            "Some feelings are too big for words.",
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.black38,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),

          if (_showHearts) const _FloatingHeartsOverlay(),
        ],
      ),
    );
  }
}

/// 💗 FLOATING HEARTS (UNCHANGED)
class _FloatingHeartsOverlay extends StatefulWidget {
  const _FloatingHeartsOverlay();

  @override
  State<_FloatingHeartsOverlay> createState() => _FloatingHeartsOverlayState();
}

class _FloatingHeartsOverlayState extends State<_FloatingHeartsOverlay>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return IgnorePointer(
      child: Positioned.fill(
        child: Stack(
          children: List.generate(24, (i) {
            final startX = _random.nextDouble() * size.width;
            final delay = _random.nextDouble();

            return AnimatedBuilder(
              animation: _controller,
              builder: (_, __) {
                final progress = (_controller.value - delay).clamp(0.0, 1.0);
                return Positioned(
                  left: startX,
                  top: size.height - progress * size.height,
                  child: Opacity(
                    opacity: 1 - progress,
                    child: const Text("💗", style: TextStyle(fontSize: 18)),
                  ),
                );
              },
            );
          }),
        ),
      ),
    );
  }
}