import 'package:flutter/material.dart';

class GetStartedScreen extends StatefulWidget {
  const GetStartedScreen({super.key});

  @override
  State<GetStartedScreen> createState() => _GetStartedScreenState();
}

class _GetStartedScreenState extends State<GetStartedScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeIn),
    );

    _slideAnimation = Tween<double>(begin: 30.0, end: 0.0).animate(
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
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFE7DAFC),
              Color(0xFFE5DCFB),
              Color(0xFFECE7FF),
              Color(0xFFE9E3FD),
            ],
            stops: [0.0, 0.35, 0.70, 1.0],
          ),
        ),
        child: Center(
          child: FittedBox(
            fit: BoxFit.contain,
            child: SizedBox(
              width: 440,
              height: 956,
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  return Opacity(
                    opacity: _fadeAnimation.value,
                    child: Transform.translate(
                      offset: Offset(0.0, _slideAnimation.value),
                      child: child,
                    ),
                  );
                },
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    // Status bar time
                    const Positioned(
                      left: 10,
                      top: 14,
                      child: Text(
                        '9:41',
                        style: TextStyle(
                          fontSize: 15.0,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                          fontFamily: 'Inter',
                        ),
                      ),
                    ),

                    // Upper decorator blobs
                    Positioned(
                      left: -48,
                      top: -32,
                      width: 139,
                      height: 140,
                      child: IgnorePointer(
                        child: Image.asset(
                          'assets/index3/167_751.png',
                          fit: BoxFit.fill,
                        ),
                      ),
                    ),
                    Positioned(
                      left: -48,
                      top: -32,
                      width: 115,
                      height: 140,
                      child: IgnorePointer(
                        child: Image.asset(
                          'assets/index3/167_752.png',
                          fit: BoxFit.fill,
                        ),
                      ),
                    ),

                    // Top-left dot grid
                    ..._buildDotGrid(
                      xs: [29, 44, 58],
                      ys: [144, 164, 184],
                      color: const Color(0xFF5E3BFB),
                    ),

                    // Top-right dot grid
                    ..._buildDotGrid(
                      xs: [366, 381, 395],
                      ys: [31, 51, 71],
                      color: const Color(0xFF7E62FF),
                    ),

                    // College logo
                    Positioned(
                      left: 126,
                      top: 46,
                      width: 188,
                      height: 188,
                      child: IgnorePointer(
                        child: Image.asset(
                          'assets/index3/167_715.png',
                          fit: BoxFit.fill,
                        ),
                      ),
                    ),

                    // College name texts
                    const Positioned(
                      left: 0,
                      top: 222,
                      width: 440,
                      child: Text(
                        'GAYATRI VIDYA PARISHAD',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 20.0,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    const Positioned(
                      left: 0,
                      top: 246,
                      width: 440,
                      child: Text(
                        'COLLEGE OF ENGINNERING',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 24.0,
                          fontWeight: FontWeight.w800,
                          color: Colors.black,
                        ),
                      ),
                    ),

                    // Separator decorator 1
                    Positioned(
                      left: 187,
                      top: 282,
                      width: 52,
                      height: 4,
                      child: Container(
                        decoration: BoxDecoration(
                          color: const Color(0xFF7B61FF),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                    Positioned(
                      left: 250,
                      top: 281,
                      width: 6,
                      height: 6,
                      child: Container(
                        decoration: const BoxDecoration(
                          color: Color(0xFF7B61FF),
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),

                    // "LEARN · CONNECT · GROW" text
                    const Positioned(
                      left: 0,
                      top: 301,
                      width: 440,
                      child: Text(
                        'LEARN · CONNECT · GROW',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 14.0,
                          fontWeight: FontWeight.w300,
                          color: Colors.black,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),

                    // Main illustrations: Wave Overlay (z-index 4)
                    Positioned(
                      left: 6,
                      top: 310,
                      width: 431,
                      height: 646,
                      child: IgnorePointer(
                        child: Image.asset(
                          'assets/index3/167_737.png',
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),

                    // Main illustrations: Building Photo (z-index 5)
                    Positioned(
                      left: 2,
                      top: 287,
                      width: 440,
                      height: 352,
                      child: IgnorePointer(
                        child: Image.asset(
                          'assets/index3/167_777.png',
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),



                    // Text on Wave
                    const Positioned(
                      left: 0,
                      top: 655,
                      width: 440,
                      child: Text(
                        'Empowering Students',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 24.0,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    const Positioned(
                      left: 0,
                      top: 689,
                      width: 440,
                      child: Text(
                        'Across All Branches',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 21.0,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF513FE4),
                        ),
                      ),
                    ),

                    // 2nd separator
                    Positioned(
                      left: 180,
                      top: 736,
                      width: 52,
                      height: 4,
                      child: Container(
                        decoration: BoxDecoration(
                          color: const Color(0xFF7B61FF),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                    Positioned(
                      left: 243,
                      top: 735,
                      width: 6,
                      height: 6,
                      child: Container(
                        decoration: const BoxDecoration(
                          color: Color(0xFF7B61FF),
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),

                    // Description text
                    const Positioned(
                      left: 71,
                      top: 755,
                      width: 297,
                      child: Text(
                        'Choose your branch, access notes, resources, placements and connect with your college community.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 16.0,
                          fontWeight: FontWeight.w400,
                          color: Colors.black,
                          height: 1.5,
                        ),
                      ),
                    ),

                    // Get Started Button
                    Positioned(
                      left: 97,
                      top: 849,
                      width: 247,
                      height: 67,
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(33.0),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF513EE4).withOpacity(0.4),
                              blurRadius: 16.0,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Material(
                          color: const Color(0xFF513EE4),
                          borderRadius: BorderRadius.circular(33.0),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(33.0),
                            onTap: () {
                              Navigator.pushNamed(context, '/login');
                            },
                            child: const Center(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    'Get Started',
                                    style: TextStyle(
                                      fontFamily: 'Inter',
                                      fontSize: 23.0,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.white,
                                    ),
                                  ),
                                  SizedBox(width: 12),
                                  Icon(
                                    Icons.arrow_forward_ios_rounded,
                                    color: Colors.white,
                                    size: 18,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _buildDotGrid({
    required List<double> xs,
    required List<double> ys,
    required Color color,
  }) {
    final List<Widget> dots = [];
    for (final double x in xs) {
      for (final double y in ys) {
        dots.add(
          Positioned(
            left: x,
            top: y,
            width: 3,
            height: 4,
            child: Container(
              color: color,
            ),
          ),
        );
      }
    }
    return dots;
  }
}
