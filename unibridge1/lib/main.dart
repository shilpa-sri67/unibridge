import 'package:flutter/material.dart';
import 'category_page.dart';

void main() {
  runApp(const UniBridgeApp());
}

class UniBridgeApp extends StatelessWidget {
  const UniBridgeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UniBridge',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: 'Segoe UI', useMaterial3: true),
      home: const HomePage(),
    );
  }
}

// ─── EXACT COLORS FROM style.css ───────────────────────────────────────────
const Color kGradientStart = Color(0xFFD7BBF3);
const Color kGradientEnd = Color(0xFF28327A);
const Color kButtonBg = Colors.white;
const Color kButtonText = Color(0xFF4E73DF);
const Color kTextWhite = Colors.white;

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [kGradientStart, kGradientEnd],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          children: [
            _Header(),
            Expanded(
              child: SingleChildScrollView(
                child: Column(children: [_HeroSection(), const _Footer()]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── HEADER ────────────────────────────────────────────────────────────────

class _Header extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Logo
            Row(
              children: [
                Container(
                  height: 45,
                  width: 45,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.25),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.school_rounded,
                    color: kTextWhite,
                    size: 28,
                  ),
                ),
                const SizedBox(width: 10),
                const Text(
                  'UniBridge',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: kTextWhite,
                  ),
                ),
              ],
            ),

            // Nav links
            Row(
              children: [
                _NavLink(label: 'Home', onTap: () {}),
                const SizedBox(width: 20),
                _NavLink(label: 'About', onTap: () {}),
                const SizedBox(width: 20),
                // Login nav link → goes to CategoryPage
                _NavLink(
                  label: 'Login',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const CategoryPage()),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _NavLink extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _NavLink({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Text(
        label,
        style: const TextStyle(
          color: kTextWhite,
          fontSize: 15,
          fontWeight: FontWeight.w500,
          decoration: TextDecoration.none,
        ),
      ),
    );
  }
}

// ─── HERO SECTION ──────────────────────────────────────────────────────────

class _HeroSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 120),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'Welcome to UniBridge',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 48,
              fontWeight: FontWeight.bold,
              color: kTextWhite,
            ),
          ),
          const SizedBox(height: 15),

          const Text(
            'One bridge, every campus solution!',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w600,
              color: kTextWhite,
            ),
          ),
          const SizedBox(height: 20),

          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 650),
            child: Text(
              'A smart student helpdesk platform designed to simplify complaints, '
              'announcements, events, support services, and campus communication '
              '— all in one place.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                color: kTextWhite.withValues(alpha: 0.95),
                height: 1.6,
              ),
            ),
          ),

          const SizedBox(height: 35),

          // Get Started → goes to CategoryPage
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CategoryPage()),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: kButtonBg,
              foregroundColor: kButtonText,
              padding: const EdgeInsets.symmetric(horizontal: 35, vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
              elevation: 3,
            ),
            child: const Text(
              'Get Started',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── FOOTER ────────────────────────────────────────────────────────────────

class _Footer extends StatelessWidget {
  const _Footer();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Text(
        '© 2026 CampusAssist — Empowering Students Digitally',
        textAlign: TextAlign.center,
        style: TextStyle(
          color: kTextWhite.withValues(alpha: 0.85),
          fontSize: 14,
        ),
      ),
    );
  }
}
