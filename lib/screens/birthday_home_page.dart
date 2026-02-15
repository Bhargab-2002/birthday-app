import 'package:flutter/material.dart';
import '../widgets/love_card.dart';
import 'love_page.dart';
import 'wishes_page.dart';
import 'future_page.dart';

class BirthdayHomePage extends StatefulWidget {
  const BirthdayHomePage({super.key});

  @override
  State<BirthdayHomePage> createState() => _BirthdayHomePageState();
}

class _BirthdayHomePageState extends State<BirthdayHomePage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _fadeAnimation =
        CurvedAnimation(parent: _controller, curve: Curves.easeIn);

    _scaleAnimation = Tween<double>(begin: 0.95, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    final horizontalPadding = screenWidth < 360 ? 16.0 : 24.0;
    final avatarSize = screenWidth < 360 ? 120.0 : 160.0;

    return Scaffold(
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: Container(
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
                        const Text(
                          "💗  💕  💗",
                          style: TextStyle(fontSize: 22),
                        ),
                        const SizedBox(height: 16),

                        // 🖼️ MAIN LOGO
                        ScaleTransition(
                          scale: _scaleAnimation,
                          child: ClipOval(
                            child: Image.asset(
                              'assets/images/IMG_7088.jpg',
                              width: avatarSize,
                              height: avatarSize,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),

                        // 🤍 Header
                        ScaleTransition(
                          scale: _scaleAnimation,
                          child: _HeaderCard(),
                        ),

                        const SizedBox(height: 32),

                        LoveCard(
                          imagePath: 'assets/images/IMG_7090.jpg',
                          title: "Thank You For Be With Me",
                          subtitle:
                              "Every version of me is better when you’re beside me",
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => LovePage()),
                          ),
                        ),

                        const SizedBox(height: 20),

                        LoveCard(
                          imagePath: 'assets/images/IMG_7095.jpg',
                          title: "Happy Birthday Adhikary",
                          subtitle: "Just for you, today",
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => WishesPage()),
                          ),
                        ),

                        const SizedBox(height: 20),

                        LoveCard(
                          imagePath: 'assets/images/IMG_7097.jpg',
                          title: "Future Doesn’t Exist But",
                          subtitle:
                              "...and still, every tomorrow I want begins with you.",
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => FuturePage()),
                          ),
                        ),

                        const SizedBox(height: 32),

                        const Text(
                          "I Love You Infinite❤️",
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
      ),
    );
  }
}

class _HeaderCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    final titleSize = screenWidth < 360 ? 20.0 : 24.0;
    final subtitleSize = screenWidth < 360 ? 12.0 : 13.0;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.96),
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: Colors.pink.withOpacity(0.18),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            "For You, On Your Special Day 💕",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: titleSize,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "Three little doors.\nEach one opens my heart.",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: subtitleSize,
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }
}