import 'dart:ui' show PathMetric, Tangent;
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../theme.dart';
import '../widgets/cute_fox.dart';

class SemestersScreen extends StatefulWidget {
  const SemestersScreen({super.key});

  @override
  State<SemestersScreen> createState() => _SemestersScreenState();
}

class _SemestersScreenState extends State<SemestersScreen> with SingleTickerProviderStateMixin {
  final double nodeHeight = 150.0; // Vertical height per node segment

  // Alternating horizontal alignments for the path nodes
  final List<double> alignments = [
    0.0,   // Center
    -0.5,  // Mid-Left
    -0.2,  // Center-Left
    0.3,   // Center-Right
    0.5,   // Mid-Right
    0.0,   // Center
    -0.4,  // Mid-Left
    0.4,   // Mid-Right
  ];

  late AnimationController _controller;
  late Animation<double> _animation;

  int _currentSemesterIndex = 0;
  int _startSemesterIndex = 0;
  int _targetSemesterIndex = 0;
  bool _isAnimating = false;

  double _lastWidth = 0.0;
  List<double> _nodeDistances = [];
  PathMetric? _pathMetric;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
    );
    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );

    _controller.addListener(() {
      setState(() {});
    });

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        setState(() {
          _currentSemesterIndex = _targetSemesterIndex;
          _isAnimating = false;
        });

        final String branchName = ModalRoute.of(context)?.settings.arguments as String? ?? 'Computer Science';
        final int semesterNum = _targetSemesterIndex + 1;
        Navigator.pushNamed(
          context,
          '/subjects',
          arguments: {
            'branch': branchName,
            'semester': 'Semester $semesterNum',
          },
        );
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _computePathData(double width) {
    final path = Path();
    double startX = width / 2 + (alignments[0] * (width / 2));
    double startY = nodeHeight / 2;
    path.moveTo(startX, startY);

    for (int i = 1; i < alignments.length; i++) {
      double endX = width / 2 + (alignments[i] * (width / 2));
      double endY = (i * nodeHeight) + (nodeHeight / 2);
      double cpY1 = startY + (nodeHeight * 0.5);
      double cpY2 = endY - (nodeHeight * 0.5);
      path.cubicTo(startX, cpY1, endX, cpY2, endX, endY);
      startX = endX;
      startY = endY;
    }

    final metrics = path.computeMetrics().toList();
    if (metrics.isNotEmpty) {
      _pathMetric = metrics.first;

      _nodeDistances = [];
      double currentDist = 0.0;
      const double step = 1.0;

      for (int i = 0; i < 8; i++) {
        double targetY = i * nodeHeight + nodeHeight / 2;
        while (currentDist < _pathMetric!.length) {
          final tangent = _pathMetric!.getTangentForOffset(currentDist);
          if (tangent != null && tangent.position.dy >= targetY) {
            break;
          }
          currentDist += step;
        }
        _nodeDistances.add(currentDist);
      }
    }
  }

  Widget _buildAnimatingFox() {
    double distance = 0.0;
    bool isMovingLeft = false;

    if (_isAnimating) {
      double startDist = _nodeDistances[_startSemesterIndex];
      double endDist = _nodeDistances[_targetSemesterIndex];
      distance = startDist + (endDist - startDist) * _animation.value;
    } else {
      distance = _nodeDistances[_currentSemesterIndex];
    }

    final Tangent? tangent = _pathMetric!.getTangentForOffset(distance);
    if (tangent == null) return const SizedBox.shrink();

    final Offset position = tangent.position;

    if (_isAnimating) {
      double endDist = _nodeDistances[_targetSemesterIndex];
      double startDist = _nodeDistances[_startSemesterIndex];
      double dx = tangent.vector.dx;
      if (endDist < startDist) {
        isMovingLeft = dx > 0;
      } else {
        isMovingLeft = dx < 0;
      }
    } else {
      isMovingLeft = tangent.vector.dx < 0;
    }

    const double foxSize = 55.0;
    final double left = position.dx - foxSize / 2;
    final double top = position.dy - 45;

    return Positioned(
      left: left,
      top: top,
      child: IgnorePointer(
        child: Transform(
          alignment: Alignment.center,
          transform: Matrix4.identity()..scale(isMovingLeft ? -1.0 : 1.0, 1.0),
          child: const CuteFox(size: foxSize),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final String branchName = ModalRoute.of(context)?.settings.arguments as String? ?? 'Computer Science';

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppTheme.bgGradient,
        ),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back_ios_new_rounded, color: AppTheme.textDark),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            branchName,
                            style: context.textTheme.headlineMedium?.copyWith(
                              fontSize: 20,
                              fontWeight: FontWeight.w900,
                              color: AppTheme.primaryPurple,
                            ),
                          ),
                          const SizedBox(height: 2),
                          const Text(
                            'Choose your current semester',
                            style: TextStyle(color: AppTheme.textMedium, fontSize: 13),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Learning Path Scrollable Area
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final double width = constraints.maxWidth;
                    
                    // Recompute path metric and node distances if width changes
                    if (_lastWidth != width || _pathMetric == null) {
                      _lastWidth = width;
                      _computePathData(width);
                    }
                    
                    return SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      padding: const EdgeInsets.only(bottom: 60.0),
                      child: Stack(
                        alignment: Alignment.topCenter,
                        children: [
                          // Winding Path Painter background
                          Positioned.fill(
                            child: CustomPaint(
                              painter: PathPainter(
                                alignments: alignments,
                                nodeHeight: nodeHeight,
                              ),
                            ),
                          ),
                          
                          // Node Widgets
                          Column(
                            children: [
                              ...List.generate(8, (index) {
                                final double alignX = alignments[index];
                                final int semesterNum = index + 1;

                                return Container(
                                  height: nodeHeight,
                                  alignment: Alignment(alignX, 0.0),
                                  child: Stack(
                                    clipBehavior: Clip.none,
                                    alignment: Alignment.center,
                                    children: [
                                      // Circular Node Button
                                      Material(
                                        color: Colors.transparent,
                                        child: InkWell(
                                          onTap: () {
                                            if (_isAnimating) return;
                                            
                                            final int targetIdx = semesterNum - 1;
                                            if (targetIdx == _currentSemesterIndex) {
                                              // Direct route if already on it
                                              Navigator.pushNamed(
                                                context,
                                                '/subjects',
                                                arguments: {
                                                  'branch': branchName,
                                                  'semester': 'Semester $semesterNum',
                                                },
                                              );
                                            } else {
                                              // Animate traveling to the semester
                                              _startSemesterIndex = _currentSemesterIndex;
                                              _targetSemesterIndex = targetIdx;
                                              _isAnimating = true;
                                              
                                              // Speed: proportional to distance
                                              int semestersPassed = (targetIdx - _currentSemesterIndex).abs();
                                              int durationMs = 800 + semestersPassed * 300;
                                              
                                              _controller.duration = Duration(milliseconds: durationMs);
                                              _controller.forward(from: 0.0);
                                            }
                                          },
                                          customBorder: const CircleBorder(),
                                          child: Container(
                                            width: 85,
                                            height: 85,
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              color: AppTheme.primaryPurple,
                                              border: Border.all(
                                                color: const Color(0xFFC7B6FF),
                                                width: 6,
                                              ),
                                              boxShadow: [
                                                BoxShadow(
                                                  color: AppTheme.primaryPurple.withOpacity(0.2),
                                                  blurRadius: 10,
                                                  offset: const Offset(0, 6),
                                                ),
                                              ],
                                            ),
                                            child: const Center(
                                              child: Icon(Icons.star_rounded, color: Colors.white, size: 40),
                                            ),
                                          ),
                                        ),
                                      ),

                                      // Semester Label below node
                                      Positioned(
                                        bottom: -28,
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(12),
                                            border: Border.all(color: AppTheme.cardBorder),
                                          ),
                                          child: Text(
                                            'Semester $semesterNum',
                                            style: const TextStyle(
                                              color: AppTheme.textDark,
                                              fontWeight: FontWeight.bold,
                                              fontSize: 12,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              }),
                              const SizedBox(height: 36.0),
                              Center(
                                child: SvgPicture.asset(
                                  'assets/Team work-amico.svg',
                                  height: 160.0,
                                ),
                              ),
                              const SizedBox(height: 16.0),
                            ],
                          ),
                          
                          // Animating mascot overlay
                          if (_pathMetric != null && _nodeDistances.isNotEmpty)
                            _buildAnimatingFox(),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}



// Custom Painter to draw a curving dashed line behind the nodes
class PathPainter extends CustomPainter {
  final List<double> alignments;
  final double nodeHeight;

  PathPainter({required this.alignments, required this.nodeHeight});

  @override
  void paint(Canvas canvas, Size size) {
    // 1. Draw wide semi-transparent purple road background
    final roadPaint = Paint()
      ..color = const Color(0xFFE3DCFF).withOpacity(0.7)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 36.0
      ..strokeCap = StrokeCap.round;

    // 2. Draw centered dashed line
    final dashPaint = Paint()
      ..color = const Color(0xFF8A70F5)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5.0
      ..strokeCap = StrokeCap.round;

    final path = Path();
    
    // Starting point (top center of the first segment)
    double startX = size.width / 2 + (alignments[0] * (size.width / 2));
    double startY = nodeHeight / 2;
    path.moveTo(startX, startY);

    for (int i = 1; i < alignments.length; i++) {
      // Find endpoints of this segment
      double endX = size.width / 2 + (alignments[i] * (size.width / 2));
      double endY = (i * nodeHeight) + (nodeHeight / 2);
      
      // Control points for bezier curve to make it smooth and snake-like
      double cpY1 = startY + (nodeHeight * 0.5);
      double cpY2 = endY - (nodeHeight * 0.5);
      
      path.cubicTo(startX, cpY1, endX, cpY2, endX, endY);
      
      startX = endX;
      startY = endY;
    }

    // Draw the wide road path
    canvas.drawPath(path, roadPaint);

    // Draw the dashed line on top
    drawDashedPath(canvas, path, dashPaint);
  }

  // Helper method to draw dashed strokes
  void drawDashedPath(Canvas canvas, Path path, Paint paint) {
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
  }

  @override
  bool shouldRepaint(covariant PathPainter oldDelegate) => false;
}
