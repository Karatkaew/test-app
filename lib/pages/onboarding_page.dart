import 'package:flutter/material.dart';
import 'song_list_page.dart';

class OnboardingPage extends StatefulWidget {
  final bool isDarkMode;
  final VoidCallback onToggleTheme;

  const OnboardingPage({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
  });

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController _controller = PageController();
  int index = 0;

  void _goNext() {
    if (index < 2) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.ease,
      );
    } else {
      _finish();
    }
  }

  void _finish() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => SongListPage(
          isDarkMode: widget.isDarkMode,
          onToggleTheme: widget.onToggleTheme,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pink = Colors.pink;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView(
                controller: _controller,
                onPageChanged: (i) => setState(() => index = i),
                children: [
                  _page(
                    icon: Icons.music_note,
                    title: 'Welcome',
                    desc: 'Save your favorite songs\nin one place',
                    color: pink,
                  ),
                  _page(
                    icon: Icons.search,
                    title: 'Search Easily',
                    desc: 'Find songs by title or artist\ninstantly',
                    color: pink,
                  ),
                  _page(
                    icon: Icons.favorite,
                    title: 'Enjoy Music',
                    desc: 'Organize & manage\nyour music style',
                    color: pink,
                  ),
                ],
              ),
            ),

            /// indicator
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                3,
                (i) => Container(
                  margin: const EdgeInsets.all(4),
                  width: index == i ? 16 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: index == i ? pink : Colors.grey,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: _finish,
                    child: const Text('Skip'),
                  ),
                  ElevatedButton(
                    onPressed: _goNext,
                    child: Text(index == 2 ? 'Get Started' : 'Next'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _page({
    required IconData icon,
    required String title,
    required String desc,
    required Color color,
  }) {
    return Padding(
      padding: const EdgeInsets.all(40),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 120, color: color),
          const SizedBox(height: 30),
          Text(
            title,
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            desc,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 16),
          ),
        ],
      ),
    );
  }
}
