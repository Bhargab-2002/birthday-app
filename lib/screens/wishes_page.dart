import 'dart:math';
import 'package:flutter/material.dart';

class WishesPage extends StatefulWidget {
  const WishesPage({super.key});

  @override
  State<WishesPage> createState() => _WishesPageState();
}

class _WishesPageState extends State<WishesPage>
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
                colors: [Color(0xFFFFF1F5), Color(0xFFFFF7E8)],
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
                              'assets/images/IMG_7095.jpg',
                              width: logoSize,
                              height: logoSize,
                              fit: BoxFit.cover,
                            ),
                          ),

                          const SizedBox(height: 20),

                          Text(
                            "Happy Birthday Adhikary",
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
                                "Happy Birthday, my love ❤️\n\n"
                                "I hope this new year of your life is beautiful,\n"
                                "wonderful, and filled with magic.\n"
                                "And honestly… how could it not be?\n"
                                "I’ll be right here with you.\n\n"
                                "I love you so, so, so much.\n\n"
                                "You’ll probably never be able to read my handwriting properly,\n"
                                "so I made this website instead —\n"
                                "just flexing my skills a little 😎\n\n"
                                "For this birthday,\n"
                                "and for every birthday that comes after,\n"
                                "I hope I get to stand by your side.\n\n"
                                "Stay happy and keep smiling always.\n"
                                "Because when you smile,\n"
                                "music starts playing in my heart.\n\n"
                                "And yes, I promise,\n"
                                "I will never let that smile fade from your face.\n\n"
                                "Once again,\n"
                                "Happy Birthday, my love. 💖✨",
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
                            "Today is yours. Smile a little extra.",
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