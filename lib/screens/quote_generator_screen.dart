import 'dart:math';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../data/quotes_data.dart';
import '../models/quote.dart';

class QuoteGeneratorScreen extends StatefulWidget {
  const QuoteGeneratorScreen({super.key});

  @override
  State<QuoteGeneratorScreen> createState() => _QuoteGeneratorScreenState();
}

class _QuoteGeneratorScreenState extends State<QuoteGeneratorScreen> {
  final Random _random = Random();
  late Quote _currentQuote;
  int _currentIndex = -1;
  bool _isHoveredNew = false;
  bool _isHoveredCopy = false;

  @override
  void initState() {
    super.initState();
    // Intercept lifecycle on creation to guarantee an initial random quote is loaded (FR-1.2)
    _generateRandomQuote(isInitial: true);
  }

  void _generateRandomQuote({bool isInitial = false}) {
    if (quotes.isEmpty) return;

    int nextIndex;
    if (quotes.length == 1) {
      nextIndex = 0;
    } else {
      // Pick a random index, ensuring it's different from the current one to feel active
      do {
        nextIndex = _random.nextInt(quotes.length);
      } while (nextIndex == _currentIndex);
    }

    if (isInitial) {
      _currentIndex = nextIndex;
      _currentQuote = quotes[_currentIndex];
    } else {
      setState(() {
        _currentIndex = nextIndex;
        _currentQuote = quotes[_currentIndex];
      });
    }
  }

  void _copyToClipboard() async {
    final textToCopy = '"${_currentQuote.text}" — ${_currentQuote.author}';
    await Clipboard.setData(ClipboardData(text: textToCopy));
    
    if (!mounted) return;

    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: const [
            Icon(Icons.check_circle_outline_rounded, color: Colors.cyanAccent),
            SizedBox(width: 12),
            Text(
              "Quote copied to clipboard!",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        backgroundColor: const Color(0xFF1E293B),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        duration: const Duration(seconds: 2),
        margin: const EdgeInsets.only(bottom: 24, left: 24, right: 24),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 1. Ambient Background Gradient
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF0F172A), // Very dark slate blue
                  Color(0xFF1E1B4B), // Deep Indigo
                  Color(0xFF0F172A),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          // Decorative glowing blobs for rich aesthetics (ImageFiltered for blurs)
          Positioned(
            top: -100,
            right: -100,
            child: ImageFiltered(
              imageFilter: ImageFilter.blur(sigmaX: 80, sigmaY: 80),
              child: Container(
                width: 300,
                height: 300,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0x1F00FFFF), // Cyan with low opacity
                ),
              ),
            ),
          ),
          Positioned(
            bottom: -120,
            left: -120,
            child: ImageFiltered(
              imageFilter: ImageFilter.blur(sigmaX: 90, sigmaY: 90),
              child: Container(
                width: 350,
                height: 350,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0x1F8C9EFF), // Indigo Accent with low opacity
                ),
              ),
            ),
          ),

          // 2. Responsive Viewport
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 600),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Application Brand/Header
                      const Icon(
                        Icons.insights_rounded,
                        color: Colors.cyanAccent,
                        size: 40,
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        "C O D E  A L P H A",
                        style: TextStyle(
                          fontSize: 13,
                          letterSpacing: 4.0,
                          fontWeight: FontWeight.w600,
                          color: Color(0x66FFFFFF), // White with 40% opacity
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        "Random Quote Generator",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Color(0xE6FFFFFF), // White with 90% opacity
                          letterSpacing: -0.5,
                        ),
                      ),
                      const SizedBox(height: 36),

                      // 3. Glassmorphic Quote Card
                      ClipRRect(
                        borderRadius: BorderRadius.circular(28),
                        child: BackdropFilter(
                          filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(36.0),
                            decoration: BoxDecoration(
                              color: const Color(0x0AFFFFFF), // White with 4% opacity
                              borderRadius: BorderRadius.circular(28),
                              border: Border.all(
                                color: const Color(0x1EFFFFFF), // White with 12% opacity
                                width: 1.5,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(0x40000000), // Black with 25% opacity
                                  blurRadius: 40,
                                  offset: const Offset(0, 20),
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Quote Icon
                                const Icon(
                                  Icons.format_quote_rounded,
                                  color: Color(0xCC00E5FF), // CyanAccent with 80% opacity
                                  size: 48,
                                ),
                                const SizedBox(height: 8),

                                // Animated Content Container (FR-2.2, NFR-2.2)
                                AnimatedSwitcher(
                                  duration: const Duration(milliseconds: 300),
                                  switchInCurve: Curves.easeOutCubic,
                                  switchOutCurve: Curves.easeInCubic,
                                  transitionBuilder: (Widget child, Animation<double> animation) {
                                    return FadeTransition(
                                      opacity: animation,
                                      child: SlideTransition(
                                        position: Tween<Offset>(
                                          begin: const Offset(0.0, 0.08),
                                          end: Offset.zero,
                                        ).animate(animation),
                                        child: child,
                                      ),
                                    );
                                  },
                                  child: Column(
                                    key: ValueKey<int>(_currentIndex),
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      // Quote Text (FR-1.1.1)
                                      Text(
                                        _currentQuote.text,
                                        style: const TextStyle(
                                          fontSize: 22,
                                          height: 1.5,
                                          fontWeight: FontWeight.w400,
                                          color: Color(0xF2FFFFFF), // White with 95% opacity
                                          fontStyle: FontStyle.italic,
                                          shadows: [
                                            Shadow(
                                              color: Color(0x4D000000), // Black with 30% opacity
                                              offset: Offset(0, 2),
                                              blurRadius: 4,
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(height: 24),
                                      // Author Name with Em-Dash prefix (FR-1.1.2)
                                      Align(
                                        alignment: Alignment.bottomRight,
                                        child: Text(
                                          "— ${_currentQuote.author}",
                                          style: const TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600,
                                            color: Colors.cyanAccent,
                                            letterSpacing: 0.5,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 40),

                      // 4. Action Node Controls
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Copy button (Premium interactive feature)
                          MouseRegion(
                            onEnter: (_) => setState(() => _isHoveredCopy = true),
                            onExit: (_) => setState(() => _isHoveredCopy = false),
                            child: AnimatedScale(
                              scale: _isHoveredCopy ? 1.05 : 1.0,
                              duration: const Duration(milliseconds: 150),
                              child: OutlinedButton(
                                onPressed: _copyToClipboard,
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: Colors.white70,
                                  side: const BorderSide(
                                    color: Color(0x33FFFFFF), // White with 20% opacity
                                    width: 1.5,
                                  ),
                                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  backgroundColor: const Color(0x05FFFFFF), // White with 2% opacity
                                ),
                                child: const Icon(Icons.content_copy_rounded, size: 20),
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),

                          // Main Trigger Control "New Quote" (FR-2.1)
                          MouseRegion(
                            onEnter: (_) => setState(() => _isHoveredNew = true),
                            onExit: (_) => setState(() => _isHoveredNew = false),
                            child: AnimatedScale(
                              scale: _isHoveredNew ? 1.05 : 1.0,
                              duration: const Duration(milliseconds: 150),
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(16),
                                  boxShadow: [
                                    BoxShadow(
                                      color: _isHoveredNew
                                          ? const Color(0x6600E5FF) // CyanAccent with 40% opacity
                                          : const Color(0x3300E5FF), // CyanAccent with 20% opacity
                                      blurRadius: _isHoveredNew ? 20 : 12,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: ElevatedButton.icon(
                                  onPressed: () => _generateRandomQuote(),
                                  icon: const Icon(
                                    Icons.refresh_rounded,
                                    color: Colors.black87,
                                    size: 20,
                                  ),
                                  label: const Text(
                                    "New Quote",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black87,
                                      letterSpacing: 0.5,
                                    ),
                                  ),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.cyanAccent,
                                    foregroundColor: Colors.black87,
                                    padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    elevation: 0,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
