import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme.dart';

class BubbleOverlay {
  final String asset;
  final double relativeX;
  final double relativeY;
  final double width;
  final double height;

  const BubbleOverlay({
    required this.asset,
    required this.relativeX,
    required this.relativeY,
    required this.width,
    required this.height,
  });
}

class BranchBubble {
  final String id;
  final String name;
  final String bubbleAsset;
  final double width;
  final double height;
  final Color accentColor;
  final List<BubbleOverlay> overlays;

  const BranchBubble({
    required this.id,
    required this.name,
    required this.bubbleAsset,
    required this.width,
    required this.height,
    required this.accentColor,
    required this.overlays,
  });
}

class BranchesScreen extends StatefulWidget {
  const BranchesScreen({super.key});

  @override
  State<BranchesScreen> createState() => _BranchesScreenState();
}

class _BranchesScreenState extends State<BranchesScreen> with TickerProviderStateMixin {
  static const List<double> branchAngles = [
    225.0, // Index 0: Data Science (top left)
    270.0, // Index 1: AIML (top center)
    315.0, // Index 2: CSE (top right)
    0.0,   // Index 3: ECE (middle right)
    40.0,  // Index 4: Mechanical (lower right)
    80.0,  // Index 5: Civil (bottom right)
    110.0, // Index 6: Chemical (bottom center-right)
    145.0, // Index 7: EEE (bottom center-left)
    180.0, // Index 8: IT (middle left)
  ];

  static const List<BranchBubble> bubbles = [
    // 0. Data Science
    BranchBubble(
      id: 'ds',
      name: 'Data Science',
      bubbleAsset: 'assets/assets/99_453.png',
      width: 109,
      height: 112,
      accentColor: Color(0xFFFFAE34),
      overlays: [
        BubbleOverlay(asset: 'assets/assets/100_275.png', relativeX: 4, relativeY: -14, width: 96, height: 144),
      ],
    ),
    // 1. AIML
    BranchBubble(
      id: 'aiml',
      name: 'AIML',
      bubbleAsset: 'assets/assets/99_438.png',
      width: 130,
      height: 130,
      accentColor: Color(0xFF9F8BFF),
      overlays: [
        BubbleOverlay(asset: 'assets/assets/100_231.png', relativeX: 23, relativeY: -2, width: 86, height: 129),
        BubbleOverlay(asset: 'assets/assets/103_241.png', relativeX: 35, relativeY: 81, width: 59, height: 33),
      ],
    ),
    // 2. Computer Science
    BranchBubble(
      id: 'cs',
      name: 'Computer Science',
      bubbleAsset: 'assets/assets/99_439.png',
      width: 109,
      height: 112,
      accentColor: Color(0xFF29B6F6),
      overlays: [
        BubbleOverlay(asset: 'assets/assets/100_248.png', relativeX: 3, relativeY: -28, width: 103, height: 154),
        BubbleOverlay(asset: 'assets/assets/103_242.png', relativeX: 24, relativeY: 67, width: 59, height: 33),
      ],
    ),
    // 3. ECE
    BranchBubble(
      id: 'ece',
      name: 'ECE',
      bubbleAsset: 'assets/assets/99_481.png',
      width: 100,
      height: 100,
      accentColor: Color(0xFFEC407A),
      overlays: [
        BubbleOverlay(asset: 'assets/assets/100_250.png', relativeX: 5, relativeY: -14, width: 87, height: 130),
        BubbleOverlay(asset: 'assets/assets/103_244.png', relativeX: 20, relativeY: 60, width: 59, height: 33),
      ],
    ),
    // 4. Mechanical
    BranchBubble(
      id: 'mechanical',
      name: 'Mechanical',
      bubbleAsset: 'assets/assets/99_474.png',
      width: 90,
      height: 90,
      accentColor: Color(0xFFFF7043),
      overlays: [
        BubbleOverlay(asset: 'assets/assets/100_253.png', relativeX: -3, relativeY: -22, width: 95, height: 142),
        BubbleOverlay(asset: 'assets/assets/103_254.png', relativeX: 15, relativeY: 60, width: 59, height: 16),
      ],
    ),
    // 5. Civil
    BranchBubble(
      id: 'civil',
      name: 'Civil',
      bubbleAsset: 'assets/assets/99_488.png',
      width: 90,
      height: 90,
      accentColor: Color(0xFFEF5350),
      overlays: [
        BubbleOverlay(asset: 'assets/assets/100_256.png', relativeX: 14, relativeY: -8, width: 70, height: 105),
        BubbleOverlay(asset: 'assets/assets/103_252.png', relativeX: 17, relativeY: 56, width: 59, height: 33),
      ],
    ),
    // 6. Chemical
    BranchBubble(
      id: 'chemical',
      name: 'Chemical',
      bubbleAsset: 'assets/assets/99_467.png',
      width: 80,
      height: 80,
      accentColor: Color(0xFF66BB6A),
      overlays: [
        BubbleOverlay(asset: 'assets/assets/100_259.png', relativeX: 5, relativeY: -22, width: 70, height: 105),
        BubbleOverlay(asset: 'assets/assets/103_250.png', relativeX: 10, relativeY: 51, width: 59, height: 18),
      ],
    ),
    // 7. EEE
    BranchBubble(
      id: 'eee',
      name: 'EEE',
      bubbleAsset: 'assets/assets/99_460.png',
      width: 90,
      height: 90,
      accentColor: Color(0xFFFFEE58),
      overlays: [
        BubbleOverlay(asset: 'assets/assets/100_269.png', relativeX: -3, relativeY: -24, width: 94, height: 141),
        BubbleOverlay(asset: 'assets/assets/103_248.png', relativeX: 14, relativeY: 55, width: 59, height: 33),
      ],
    ),
    // 8. IT
    BranchBubble(
      id: 'it',
      name: 'Information Tech',
      bubbleAsset: 'assets/assets/99_446.png',
      width: 100,
      height: 100,
      accentColor: Color(0xFF26C6DA),
      overlays: [
        BubbleOverlay(asset: 'assets/assets/100_272.png', relativeX: 4, relativeY: -18, width: 97, height: 146),
        BubbleOverlay(asset: 'assets/assets/103_246.png', relativeX: 20, relativeY: 70, width: 59, height: 33),
      ],
    ),
  ];

  late AnimationController _floatingController;
  late AnimationController _timelineController;

  int _aimedIndex = 1;
  int _targetIndex = -1;
  bool _isDragging = false;
  bool _isZoomingToNextScreen = false;

  @override
  void initState() {
    super.initState();

    _floatingController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();

    _floatingController.addListener(() {
      setState(() {});
    });

    _timelineController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2300),
    );

    _timelineController.addListener(() {
      final double ms = _timelineController.value * 2300.0;
      if (ms >= 1800.0 && !_isZoomingToNextScreen) {
        setState(() {
          _isZoomingToNextScreen = true;
        });
      }
      setState(() {});
    });

    _timelineController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        Navigator.pushNamed(
          context,
          '/semesters',
          arguments: bubbles[_targetIndex].name,
        ).then((_) {
          if (mounted) {
            setState(() {
              _targetIndex = -1;
              _isZoomingToNextScreen = false;
              _timelineController.reset();
            });
          }
        });
      }
    });
  }

  @override
  void dispose() {
    _floatingController.dispose();
    _timelineController.dispose();
    super.dispose();
  }

  Offset _getBubblePosition(int index, BuildContext context) {
    final media = MediaQuery.of(context);
    final double width = media.size.width;
    final double height = media.size.height - media.padding.top - media.padding.bottom;

    final double cx = width / 2;
    final double cy = height * 0.43;
    final double R = math.min(width * 0.38, height * 0.22);

    final double angleRad = branchAngles[index] * math.pi / 180;
    final double baseX = cx + R * math.cos(angleRad);
    final double baseY = cy + R * math.sin(angleRad);

    final double floatingVal = _floatingController.value * 2 * math.pi;
    final double phaseOffset = index * 2 * math.pi / bubbles.length;
    final double dy = math.sin(floatingVal + phaseOffset) * 8.0;
    final double dx = math.cos(floatingVal + phaseOffset) * 4.0;

    return Offset(baseX + dx, baseY + dy);
  }

  int _findClosestBranchIndex(Offset localPos, BuildContext context) {
    int closestIdx = 1;
    double minDist = double.infinity;
    for (int i = 0; i < bubbles.length; i++) {
      final Offset pos = _getBubblePosition(i, context);
      final dx = localPos.dx - pos.dx;
      final dy = localPos.dy - pos.dy;
      final dist = dx * dx + dy * dy;
      if (dist < minDist) {
        minDist = dist;
        closestIdx = i;
      }
    }
    return closestIdx;
  }

  void _updateAim(Offset localPos, BuildContext context) {
    final closestIndex = _findClosestBranchIndex(localPos, context);

    setState(() {
      _isDragging = true;
      _aimedIndex = closestIndex;
    });
  }

  void _triggerShoot(BuildContext context) {
    if (_timelineController.isAnimating || _targetIndex != -1) return;

    setState(() {
      _isDragging = false;
      _targetIndex = _aimedIndex;
    });

    _timelineController.forward(from: 0.0);
  }

  Widget? _buildChargeAura(double ms, double startX, double startY) {
    if (_targetIndex == -1 || ms < 400.0 || ms >= 800.0) return null;
    final double auraT = (ms - 400.0) / 400.0;
    final double auraScale = 0.8 + 0.4 * auraT;
    final double auraOpacity = 0.3 + 0.7 * auraT;
    
    return Positioned(
      left: startX - 80.0 * auraScale,
      top: startY - 80.0 * auraScale,
      width: 160.0 * auraScale,
      height: 160.0 * auraScale,
      child: IgnorePointer(
        child: Opacity(
          opacity: auraOpacity.clamp(0.0, 1.0),
          child: Image.asset(
            'assets/orb_charge_aura.png',
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }

  Widget? _buildProjectile(double ms, double projX, double projY, double flightAngle) {
    if (_targetIndex == -1 || ms < 800.0 || ms >= 1300.0) return null;

    const double streakLength = 90.0;
    const double streakThickness = 12.0;
    const double streakOffset = 45.0; // Center offset to put the front of the streak at the orb center

    final double streakX = projX - math.cos(flightAngle) * streakOffset;
    final double streakY = projY - math.sin(flightAngle) * streakOffset;

    return Stack(
      children: [
        Positioned(
          left: streakX - streakLength / 2,
          top: streakY - streakThickness / 2,
          width: streakLength,
          height: streakThickness,
          child: IgnorePointer(
            child: Transform.rotate(
              angle: flightAngle,
              child: Image.asset(
                'assets/speed_streak.png',
                fit: BoxFit.fill,
              ),
            ),
          ),
        ),
        Positioned(
          left: projX - 18, // 36px wide -> 18px radius
          top: projY - 18,
          width: 36,
          height: 36,
          child: IgnorePointer(
            child: Image.asset(
              'assets/magic_orb.png',
              fit: BoxFit.contain,
            ),
          ),
        ),
      ],
    );
  }

  Widget? _buildProjectileTrail(
    double ms,
    BuildContext context,
    Offset start,
    Offset control,
    Offset target,
  ) {
    if (_targetIndex == -1 || ms < 800.0 || ms >= 1300.0) return null;
    final double flightT = (ms - 800.0) / 500.0;

    final List<Widget> particles = [];

    // Render 10 particles behind the orb
    for (int i = 1; i <= 10; i++) {
      final double delay = i * 0.035; // delay step along bezier progress
      final double particleT = flightT - delay;
      if (particleT < 0.0) continue;

      // Calculate position at particleT
      final double px = (1.0 - particleT) * (1.0 - particleT) * start.dx +
          2.0 * (1.0 - particleT) * particleT * control.dx +
          particleT * particleT * target.dx;
      final double py = (1.0 - particleT) * (1.0 - particleT) * start.dy +
          2.0 * (1.0 - particleT) * particleT * control.dy +
          particleT * particleT * target.dy;

      final double opacity = (1.0 - (i / 10.0)).clamp(0.0, 1.0);
      final double scale = (0.7 - (i * 0.05)).clamp(0.1, 0.7);

      particles.add(
        Positioned(
          left: px - 25,
          top: py - 25,
          width: 50,
          height: 50,
          child: IgnorePointer(
            child: Transform.rotate(
              angle: i * 0.5,
              child: Transform.scale(
                scale: scale,
                child: Opacity(
                  opacity: opacity,
                  child: Image.asset(
                    'assets/bubble_pop_stars.png',
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    }

    return Stack(
      children: particles,
    );
  }

  Widget? _buildImpactBurst(double ms, BuildContext context) {
    if (_targetIndex == -1 || ms < 1300.0 || ms >= 1600.0) return null;
    final Offset targetCoords = _getBubblePosition(_targetIndex, context);
    final double burstT = (ms - 1300.0) / 300.0;
    final double scale = 0.5 + 1.5 * burstT;
    final double opacity = (1.0 - burstT).clamp(0.0, 1.0);

    return Positioned(
      left: targetCoords.dx - 120 * scale,
      top: targetCoords.dy - 120 * scale,
      width: 240 * scale,
      height: 240 * scale,
      child: IgnorePointer(
        child: Opacity(
          opacity: opacity,
          child: Stack(
            children: [
              Positioned.fill(
                child: Image.asset(
                  'assets/bubble_ring.png',
                  fit: BoxFit.contain,
                ),
              ),
              Positioned.fill(
                child: Image.asset(
                  'assets/bubble_pop_stars.png',
                  fit: BoxFit.contain,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final double width = media.size.width;
    final double height = media.size.height - media.padding.top - media.padding.bottom;
    final double cx = width / 2;

    final double startX = cx + 5.0;
    final double startY = height - 90.0;

    double projX = startX;
    double projY = startY;

    final double ms = _targetIndex != -1 ? _timelineController.value * 2300.0 : 0.0;

    Offset start = Offset(startX, startY);
    Offset target = _targetIndex != -1 ? _getBubblePosition(_targetIndex, context) : Offset.zero;
    double dx = target.dx - start.dx;
    double dy = target.dy - start.dy;
    double distance = math.sqrt(dx * dx + dy * dy);
    double arcHeight = distance * 0.3;
    double midX = (start.dx + target.dx) / 2.0;
    double controlX = midX + (target.dx == start.dx ? 40.0 : (target.dx - start.dx).sign * 40.0);
    double controlY = math.min(start.dy, target.dy) - arcHeight;
    Offset control = Offset(controlX, controlY);

    double flightAngle = 0.0;

    if (_targetIndex != -1 && ms >= 800.0 && ms < 1300.0) {
      final double flightT = (ms - 800.0) / 500.0;

      projX = (1.0 - flightT) * (1.0 - flightT) * start.dx + 2.0 * (1.0 - flightT) * flightT * control.dx + flightT * flightT * target.dx;
      projY = (1.0 - flightT) * (1.0 - flightT) * start.dy + 2.0 * (1.0 - flightT) * flightT * control.dy + flightT * flightT * target.dy;

      final double vx = 2.0 * (1.0 - flightT) * (control.dx - start.dx) + 2.0 * flightT * (target.dx - control.dx);
      final double vy = 2.0 * (1.0 - flightT) * (control.dy - start.dy) + 2.0 * flightT * (target.dy - control.dy);
      flightAngle = math.atan2(vy, vx);
    }

    String foxAsset = 'assets/fox_idle.png';
    if (_targetIndex != -1) {
      if (ms < 200.0) {
        foxAsset = 'assets/fox_idle.png';
      } else if (ms < 400.0) {
        final Offset target = _getBubblePosition(_targetIndex, context);
        if (target.dx < cx) {
          foxAsset = 'assets/fox_aim_left.png';
        } else {
          foxAsset = 'assets/fox_aim_right.png';
        }
      } else if (ms < 800.0) {
        foxAsset = 'assets/fox_charge.png';
      } else if (ms < 1300.0) {
        foxAsset = 'assets/fox_throw.png';
      } else {
        foxAsset = 'assets/fox_celebrate.png';
      }
    } else {
      if (_isDragging) {
        final Offset target = _getBubblePosition(_aimedIndex, context);
        if (target.dx < cx) {
          foxAsset = 'assets/fox_aim_left.png';
        } else {
          foxAsset = 'assets/fox_aim_right.png';
        }
      } else {
        foxAsset = 'assets/fox_idle.png';
      }
    }

    final Offset heroCenter = _targetIndex != -1
        ? _getBubblePosition(_targetIndex, context)
        : Offset(width / 2, height / 2);

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppTheme.bgGradient,
        ),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 600),
          curve: Curves.easeInOutCubic,
          transform: Matrix4.identity()
            ..translate(heroCenter.dx, heroCenter.dy)
            ..scale(_isZoomingToNextScreen ? 4.5 : 1.0)
            ..translate(-heroCenter.dx, -heroCenter.dy),
          child: AnimatedOpacity(
            duration: const Duration(milliseconds: 500),
            opacity: _isZoomingToNextScreen ? 0.0 : 1.0,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned.fill(
                  child: Image.asset(
                    'assets/assets/99_567.png',
                    fit: BoxFit.cover,
                  ),
                ),

                Positioned(
                  left: -16,
                  top: 61,
                  width: 487,
                  height: 238,
                  child: IgnorePointer(
                    child: AnimatedBuilder(
                      animation: _floatingController,
                      builder: (context, child) {
                        return Opacity(
                          opacity: 0.45 + 0.45 * math.sin(_floatingController.value * 2 * math.pi),
                          child: Image.asset(
                            'assets/assets/98_437.png',
                            fit: BoxFit.fill,
                          ),
                        );
                      },
                    ),
                  ),
                ),

                Positioned.fill(
                  child: SafeArea(
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Positioned.fill(
                          child: GestureDetector(
                      behavior: HitTestBehavior.translucent,
                      onPanStart: (details) {
                        if (_timelineController.isAnimating || _isZoomingToNextScreen) return;
                        _updateAim(details.localPosition, context);
                      },
                      onPanUpdate: (details) {
                        if (_timelineController.isAnimating || _isZoomingToNextScreen) return;
                        _updateAim(details.localPosition, context);
                      },
                      onPanEnd: (details) {
                        if (_timelineController.isAnimating || _isZoomingToNextScreen) return;
                        _triggerShoot(context);
                      },
                      onTapUp: (details) {
                        if (_timelineController.isAnimating || _isZoomingToNextScreen) return;
                        _updateAim(details.localPosition, context);
                        _triggerShoot(context);
                      },
                    ),
                  ),

                  Positioned(
                    top: 16,
                    left: 20,
                    right: 20,
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Let\'s Begin! 🎯',
                              style: TextStyle(
                                fontSize: 13.0,
                                fontWeight: FontWeight.bold,
                                color: AppTheme.textMedium,
                              ),
                            ),
                            Material(
                              color: Colors.transparent,
                              child: IconButton(
                                icon: const Icon(Icons.close_rounded, color: AppTheme.textMedium),
                                onPressed: () {
                                  Navigator.pushReplacementNamed(context, '/login');
                                },
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        RichText(
                          textAlign: TextAlign.center,
                          text: const TextSpan(
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                              color: AppTheme.textDark,
                            ),
                            children: [
                              TextSpan(text: 'Shoot the bubble of\nthe '),
                              TextSpan(
                                text: 'branch',
                                style: TextStyle(color: AppTheme.primaryPurple),
                              ),
                              TextSpan(text: ' you want to learn'),
                            ],
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Drag to Aim • Release to Shoot',
                          style: TextStyle(
                            fontSize: 12.0,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.textMedium,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ],
                    ),
                  ),

                  if (_isDragging && _targetIndex == -1)
                    Positioned.fill(
                      child: IgnorePointer(
                        child: CustomPaint(
                          painter: DashedLinePainter(
                            start: Offset(startX, startY),
                            end: _getBubblePosition(_aimedIndex, context),
                          ),
                        ),
                      ),
                    ),

                  ...List.generate(bubbles.length, (index) {
                    final b = bubbles[index];
                    final Offset pos = _getBubblePosition(index, context);

                    double scale = 1.0;
                    if (_targetIndex != -1) {
                      if (_targetIndex == index) {
                        if (ms >= 1600.0 && ms < 1800.0) {
                          final double bounceT = (ms - 1600.0) / 200.0;
                          scale = 1.0 + 0.3 * math.sin(bounceT * math.pi);
                        } else {
                          scale = 1.0;
                        }
                      } else {
                        if (ms >= 1600.0) {
                          scale = 0.0;
                        } else {
                          scale = 1.0;
                        }
                      }
                    } else if (_isDragging && _aimedIndex == index) {
                      scale = 1.12;
                    }

                    return Positioned(
                      left: pos.dx - b.width / 2,
                      top: pos.dy - b.height / 2,
                      width: b.width,
                      height: b.height,
                      child: IgnorePointer(
                        child: AnimatedScale(
                          scale: scale,
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeOutBack,
                          child: Stack(
                            clipBehavior: Clip.none,
                            children: [
                              if (_targetIndex != -1 && index == _targetIndex && ms >= 1600.0)
                                Positioned.fill(
                                  child: Container(
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      boxShadow: [
                                        BoxShadow(
                                          color: b.accentColor.withOpacity(0.8),
                                          blurRadius: 30,
                                          spreadRadius: 8,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              Positioned.fill(
                                child: Image.asset(b.bubbleAsset),
                              ),
                              ...b.overlays.map((ov) {
                                return Positioned(
                                  left: ov.relativeX,
                                  top: ov.relativeY,
                                  width: ov.width,
                                  height: ov.height,
                                  child: Image.asset(ov.asset),
                                );
                              }),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),

                  Positioned(
                    left: cx - 110,
                    bottom: 0,
                    width: 220,
                    height: 330,
                    child: IgnorePointer(
                      child: AnimatedBuilder(
                        animation: _floatingController,
                        builder: (context, child) {
                          final double breathe = math.sin(_floatingController.value * 2 * math.pi) * 3.0;
                          final double scale = 1.0 + math.sin(_floatingController.value * 2 * math.pi) * 0.015;

                          return Transform.translate(
                            offset: Offset(0, breathe),
                            child: Transform.scale(
                              scale: scale,
                              child: Image.asset(
                                foxAsset,
                                fit: BoxFit.contain,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),

                  if (_buildChargeAura(ms, startX, startY) != null)
                    _buildChargeAura(ms, startX, startY)!,

                  if (_buildProjectileTrail(ms, context, start, control, target) != null)
                    _buildProjectileTrail(ms, context, start, control, target)!,

                  if (_buildProjectile(ms, projX, projY, flightAngle) != null)
                    _buildProjectile(ms, projX, projY, flightAngle)!,

                  if (_buildImpactBurst(ms, context) != null)
                    _buildImpactBurst(ms, context)!,


                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class DashedLinePainter extends CustomPainter {
  final Offset start;
  final Offset end;

  DashedLinePainter({required this.start, required this.end});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF29B6F6).withOpacity(0.9)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.5
      ..strokeCap = StrokeCap.round;

    final double dx = end.dx - start.dx;
    final double dy = end.dy - start.dy;
    final double distance = math.sqrt(dx * dx + dy * dy);
    final double arcHeight = distance * 0.3;

    final double midX = (start.dx + end.dx) / 2.0;
    final double controlX = midX + (end.dx == start.dx ? 40.0 : (end.dx - start.dx).sign * 40.0);
    final double controlY = math.min(start.dy, end.dy) - arcHeight;

    final path = Path()
      ..moveTo(start.dx, start.dy)
      ..quadraticBezierTo(controlX, controlY, end.dx, end.dy);

    const double dashWidth = 8.0;
    const double dashSpace = 8.0;
    final metrics = path.computeMetrics();
    for (final metric in metrics) {
      double distance = 0.0;
      while (distance < metric.length) {
        final double nextDistance = distance + dashWidth;
        final Path extract = metric.extractPath(distance, nextDistance);
        canvas.drawPath(extract, paint);
        distance = nextDistance + dashSpace;
      }
    }

    final targetPaint = Paint()
      ..color = Colors.white.withOpacity(0.95)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5;

    canvas.drawCircle(end, 14, targetPaint);
    canvas.drawCircle(end, 30, targetPaint..strokeWidth = 1.25..color = Colors.white.withOpacity(0.5));
    
    final tickPaint = Paint()
      ..color = Colors.white.withOpacity(0.9)
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(Offset(end.dx - 6, end.dy), Offset(end.dx + 6, end.dy), tickPaint);
    canvas.drawLine(Offset(end.dx, end.dy - 6), Offset(end.dx, end.dy + 6), tickPaint);
  }

  @override
  bool shouldRepaint(covariant DashedLinePainter oldDelegate) =>
      oldDelegate.start != start || oldDelegate.end != end;
}
