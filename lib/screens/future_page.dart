import 'dart:math';
import 'package:flutter/material.dart';

class FuturePage extends StatefulWidget {
  const FuturePage({super.key});

  @override
  State<FuturePage> createState() => _FuturePageState();
}

class _FuturePageState extends State<FuturePage> {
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
                colors: [
                  Color(0xFFFFF1F5),
                  Color(0xFFEDE9FE),
                ],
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

                          const SizedBox(height: 20),

                          ClipOval(
                            child: Image.asset(
                              'assets/images/IMG_7097.jpg',
                              width: logoSize,
                              height: logoSize,
                              fit: BoxFit.cover,
                            ),
                          ),

                          const SizedBox(height: 20),

                          Text(
                            "Future Doesn’t Exist But",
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
                              child: Column(
                                children: [
                                  Text(
                                    "I always used to say that the future doesn’t exist,\n"
                                    "that all we have is today.\n"
                                    "But ever since I fell in love with you,\n"
                                    "I’ve started dreaming.\n"
                                    "I imagine how beautiful life would be\n"
                                    "if you were by my side for my entire journey.\n\n"
                                    "I know things aren’t easy right now.\n"
                                    "There will be challenges,\n"
                                    "and yes, our relationship might even become long-distance.\n"
                                    "But we won’t give up.\n"
                                    "Together, we’ll make it happen.\n\n"
                                    "I have never loved anyone like this before.\n"
                                    "I want to spend my whole life with you.\n\n"
                                    "And now, you really don’t have a choice anymore, Priyanka Adhikary 😉\n"
                                    "Whether you like it or not,\n"
                                    "you’re going to spend your entire life\n"
                                    "with this handsome, intelligent, gentleman right here.\n\n"
                                    "And honestly…\n"
                                    "Every future I dream of has you written into it. ❤️",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: bodyTextSize,
                                      height: 1.6,
                                      color: Colors.black87,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          const SizedBox(height: 18),

                          const Text(
                            "No promises. Just hope, honesty, and love.",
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
    )..repeat(reverse: false);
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