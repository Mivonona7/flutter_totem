import 'package:flutter/material.dart';
import 'package:AndrehyApp/pageviews/acceuilpage.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final PageController _controller = PageController();
  int _currentPage = 0;

  void _nextPage() {
    if (_currentPage < 2) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const AccueilPage()),
      );
    }
  }

  Widget _buildPage({
    required String image,
    required String title,
    required String description,
    bool isLastPage = false,
  }) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Container(
          decoration: BoxDecoration(
            image: DecorationImage(image: AssetImage(image), fit: BoxFit.cover),
          ),
        ),
        Container(color: Colors.black.withOpacity(0.5)),
        Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                Text(
                  description,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 16, color: Colors.white70),
                ),
                const SizedBox(height: 40),
                if (isLastPage)
                  ElevatedButton(
                    onPressed: _nextPage,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 40,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: const Text(
                      "Hijery",
                      style: TextStyle(fontSize: 18, color: Colors.white),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _controller,
        onPageChanged: (index) => setState(() => _currentPage = index),
        children: [
          _buildPage(
            image: "assets/images/sary1.jpg",
            title: "Andrehy Mivonona",
            description:
                "Tian'ise hofantatra ve hoe iza i Andrehy Mivonona, avy aiza izy, ary inona ny mampiavaka azy amin'ny tily hafa? Andao hianatra bebe kokoa momba azy!",
          ),
          _buildPage(
            image: "assets/images/sary2.jpg",
            title: "Tantara sy sampana misy azy",
            description:
                "hofantarina ihany koa ny fivondronana misy azy , ireo dingana sy niainany ary ireo fahatsiarovana hitany fa tsara teo amin'ny sehatra ny skotisma.",
          ),
          _buildPage(
            image: "assets/images/sary2.jpg",
            title: "Hizara hafatra sy fifaliana amin'ise izy",
            description:
                "ho hitan'ise ihany koa hoe inona avy ny zavatra  vitany sy faniriana tiany ho atao eo amin'ny sehatra fiaraha monina, firenena.",
            isLastPage: true,
          ),
        ],
      ),
      floatingActionButton: _currentPage < 2
          ? FloatingActionButton(
              onPressed: _nextPage,
              backgroundColor: Colors.green,
              child: const Icon(Icons.arrow_forward, color: Colors.white),
            )
          : null,
    );
  }
}
