import 'package:flutter/material.dart';
import 'birthday_home_page.dart';

class LoveLoginPage extends StatefulWidget {
  const LoveLoginPage({super.key});

  @override
  State<LoveLoginPage> createState() => _LoveLoginPageState();
}

class _LoveLoginPageState extends State<LoveLoginPage>
    with SingleTickerProviderStateMixin {
  final TextEditingController _controller = TextEditingController();
  String? errorText;

  late AnimationController _loveController;
  late Animation<double> _scaleAnimation;
  bool _showLoveBoom = false;

  OverlayEntry? _overlayEntry;

  @override
  void initState() {
    super.initState();

    _loveController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _scaleAnimation = Tween<double>(begin: 0.6, end: 1.2).animate(
      CurvedAnimation(parent: _loveController, curve: Curves.easeOutBack),
    );
  }

  @override
  void dispose() {
    _loveController.dispose();
    _overlayEntry?.remove();
    super.dispose();
  }

  Future<void> _showLoveBoomOverlay() async {
    _overlayEntry = OverlayEntry(
      builder: (context) {
        final size = MediaQuery.of(context).size;

        return Positioned.fill(
          child: IgnorePointer(
            child: Material(
              color: Colors.transparent,
              child: _LoveBoomAnimation(size: size),
            ),
          ),
        );
      },
    );

    Overlay.of(context, rootOverlay: true).insert(_overlayEntry!);

    await Future.delayed(const Duration(milliseconds: 900));

    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  void _checkLove() async {
    final input = _controller.text.trim().toLowerCase();

    if (input == "i love you") {
      setState(() {
        _showLoveBoom = true;
      });

      await _loveController.forward();
      await _showLoveBoomOverlay();

      if (mounted) {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => BirthdayHomePage()),
        );
      }
    } else {
      setState(() {
        errorText = "Try again… I’m listening 💗";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    final horizontalPadding = screenWidth < 360 ? 16.0 : 24.0;
    final logoSize = screenWidth < 360 ? 120.0 : 160.0;
    final titleSize = screenWidth < 360 ? 22.0 : 26.0;
    final subtitleSize = screenWidth < 360 ? 13.0 : 14.0;

    return Scaffold(
      body: Container(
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
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: Center(
                    child: Padding(
                      padding: EdgeInsets.all(horizontalPadding),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // LOGO
                          ScaleTransition(
                            scale: _showLoveBoom
                                ? _scaleAnimation
                                : const AlwaysStoppedAnimation(1.0),
                            child: ClipOval(
                              child: Image.asset(
                                'assets/images/Snapseed 5.jpg',
                                width: logoSize,
                                height: logoSize,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),

                          const SizedBox(height: 16),

                          Text(
                            "Say it to enter Bhargab’s heart💗",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: titleSize,
                              fontWeight: FontWeight.w600,
                            ),
                          ),

                          const SizedBox(height: 6),

                          Text(
                            "Only one phrase opens this door",
                            style: TextStyle(
                              fontSize: subtitleSize,
                              color: Colors.black54,
                            ),
                          ),

                          const SizedBox(height: 30),

                          Container(
                            width: double.infinity,
                            constraints: const BoxConstraints(maxWidth: 420),
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(24),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.pink.withOpacity(0.15),
                                  blurRadius: 20,
                                  offset: const Offset(0, 10),
                                ),
                              ],
                            ),
                            child: Column(
                              children: [
                                TextField(
                                  controller: _controller,
                                  textAlign: TextAlign.center,
                                  decoration: InputDecoration(
                                    hintText: "Type the magic words…",
                                    errorText: errorText,
                                    filled: true,
                                    fillColor: const Color(0xFFFFF7FA),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(18),
                                      borderSide: BorderSide.none,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 20),
                                ElevatedButton(
                                  onPressed: _checkLove,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.pinkAccent,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(30),
                                    ),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 40,
                                      vertical: 14,
                                    ),
                                  ),
                                  child: const Text(
                                    "Enter My Heart ❤️",
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 24),

                          const Text(
                            "Made with love, just for you",
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.black38,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

/// 💥 LOVE BOOM ANIMATION (UNCHANGED)
class _LoveBoomAnimation extends StatefulWidget {
  final Size size;

  const _LoveBoomAnimation({required this.size});

  @override
  State<_LoveBoomAnimation> createState() => _LoveBoomAnimationState();
}

class _LoveBoomAnimationState extends State<_LoveBoomAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..forward();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Center(
          child: ScaleTransition(
            scale: Tween(begin: 0.3, end: 2.4).animate(
              CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
            ),
            child: const Text("❤️", style: TextStyle(fontSize: 90)),
          ),
        ),

        ...List.generate(7, (i) {
          return AnimatedBuilder(
            animation: _controller,
            builder: (_, __) {
              final progress = _controller.value;
              return Positioned(
                left: widget.size.width / 2 - 100 + i * 30,
                top: widget.size.height / 2 - progress * 300,
                child: Opacity(
                  opacity: 1 - progress,
                  child: const Text("💗", style: TextStyle(fontSize: 28)),
                ),
              );
            },
          );
        }),
      ],
    );
  }
}