import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../theme.dart';
import '../widgets/cute_fox.dart';

class Unit {
  final int number;
  final String title;
  final String description;
  final double progress; // 0.0 to 1.0
  final bool isLocked;

  const Unit({
    required this.number,
    required this.title,
    required this.description,
    required this.progress,
    required this.isLocked,
  });
}

class UnitsScreen extends StatelessWidget {
  const UnitsScreen({super.key});

  static const List<Unit> units = [
    Unit(
      number: 1,
      title: 'Foundations & Basics',
      description: 'Review core definitions, simple formulas, and introductory reference guides.',
      progress: 1.0,
      isLocked: false,
    ),
    Unit(
      number: 2,
      title: 'Core Concepts & Theories',
      description: 'Dive deeper into core modules. Complete all the lessons in this unit to advance and continue your learning.',
      progress: 0.4,
      isLocked: false,
    ),
    Unit(
      number: 3,
      title: 'Advanced Methodology',
      description: 'Explore sophisticated algorithms, design methodologies, and implementation structures.',
      progress: 0.0,
      isLocked: true,
    ),
    Unit(
      number: 4,
      title: 'Case Studies & Integration',
      description: 'Analyze real-world scenarios, complete industrial case studies, and apply theoretical models.',
      progress: 0.0,
      isLocked: true,
    ),
    Unit(
      number: 5,
      title: 'Review & Self Assessment',
      description: 'Review everything you learned and test your understanding with comprehensive notes.',
      progress: 0.0,
      isLocked: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final Map<String, String> args = (ModalRoute.of(context)?.settings.arguments as Map<String, String>?) ?? {
      'branch': 'Computer Science',
      'semester': 'Semester 3',
    };

    final String branchName = args['branch']!;
    final String semesterName = args['semester']!;
    final String? subjectName = args['subject'];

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
                            subjectName ?? '$branchName • $semesterName',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: context.textTheme.headlineMedium?.copyWith(
                              fontSize: 16,
                              fontWeight: FontWeight.w900,
                              color: AppTheme.primaryPurple,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            subjectName != null ? '$branchName • $semesterName' : 'Units Progression',
                            style: const TextStyle(color: AppTheme.textMedium, fontSize: 13),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              Expanded(
                child: ListView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
                  children: [
                    // Top Progress Bar widget matching the middle screen header of reference image
                    Container(
                      padding: const EdgeInsets.all(20.0),
                      decoration: BoxDecoration(
                        gradient: AppTheme.primaryGradient,
                        borderRadius: BorderRadius.circular(24.0),
                        boxShadow: [
                          BoxShadow(
                            color: AppTheme.primaryPurple.withOpacity(0.24),
                            blurRadius: 16,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Row(
                            children: [
                              Expanded(
                                child: Text(
                                  'Current Topic: Introduction',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w800,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                              Icon(Icons.menu_book_rounded, color: Colors.white, size: 20),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Keep studying to unlock Semester exams!',
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.85),
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(height: 16),
                          // Custom Orange Progress Bar
                          Row(
                            children: [
                              Expanded(
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: Container(
                                    height: 14,
                                    color: Colors.white.withOpacity(0.2),
                                    alignment: Alignment.centerLeft,
                                    child: FractionallySizedBox(
                                      widthFactor: 0.40,
                                      child: Container(
                                        decoration: BoxDecoration(
                                          gradient: AppTheme.orangeGradient,
                                          borderRadius: BorderRadius.circular(10),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              const Text(
                                '40%',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24.0),
                    Center(
                      child: SvgPicture.asset(
                        'assets/Group discussion-amico.svg',
                        height: 140.0,
                      ),
                    ),
                    const SizedBox(height: 24.0),

                    // Iterate through the units
                    ...units.map((unit) {
                      if (unit.number == 2) {
                        // High-Fidelity Active Unit card matching the left screen of reference image
                        return Padding(
                          padding: const EdgeInsets.only(top: 24.0, bottom: 20.0),
                          child: Stack(
                            clipBehavior: Clip.none,
                            alignment: Alignment.topCenter,
                            children: [
                              // Main Card Container with Purple/Lavender Gradient
                              Container(
                                width: double.infinity,
                                padding: const EdgeInsets.fromLTRB(24, 60, 24, 24),
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      Color(0xFFBCA6FF),
                                      Color(0xFF886BF4),
                                    ],
                                  ),
                                  borderRadius: BorderRadius.circular(32.0),
                                  boxShadow: [
                                    BoxShadow(
                                      color: AppTheme.primaryPurple.withOpacity(0.3),
                                      blurRadius: 20,
                                      offset: const Offset(0, 10),
                                    ),
                                  ],
                                ),
                                child: Column(
                                  children: [
                                    // Lock/Unlock circular indicator
                                    Container(
                                      width: 54,
                                      height: 54,
                                      decoration: const BoxDecoration(
                                        color: Colors.white,
                                        shape: BoxShape.circle,
                                      ),
                                      child: const Center(
                                        child: Icon(
                                          Icons.lock_open_rounded,
                                          color: AppTheme.primaryPurple,
                                          size: 26,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                    // Title
                                    Text(
                                      'Unit ${unit.number}',
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w900,
                                        fontSize: 24,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    // Description
                                    Text(
                                      unit.description,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: Colors.white.withOpacity(0.9),
                                        fontSize: 14,
                                        height: 1.4,
                                      ),
                                    ),
                                    const SizedBox(height: 20),
                                    // Action Button
                                    SizedBox(
                                      width: double.infinity,
                                      child: ElevatedButton(
                                        onPressed: () {
                                          Navigator.pushNamed(
                                            context,
                                            '/pdfs',
                                            arguments: {
                                              'branch': branchName,
                                              'semester': semesterName,
                                              'unit': 'Unit ${unit.number}',
                                            },
                                          );
                                        },
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.white,
                                          foregroundColor: AppTheme.primaryPurple,
                                          padding: const EdgeInsets.symmetric(vertical: 16),
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(20),
                                          ),
                                          elevation: 2,
                                        ),
                                        child: const Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              'Keep Going',
                                              style: TextStyle(
                                                fontSize: 16.0,
                                                fontWeight: FontWeight.bold,
                                                color: AppTheme.primaryPurple,
                                              ),
                                            ),
                                            SizedBox(width: 4),
                                            Icon(Icons.local_fire_department_rounded, color: AppTheme.accentOrange, size: 20),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              // Cute Fox Mascot Sitting on the Top Center Border
                              Positioned(
                                top: -38,
                                child: Container(
                                  padding: const EdgeInsets.all(4),
                                  child: const CuteFox(size: 80.0),
                                ),
                              ),
                            ],
                          ),
                        );
                      } else {
                        // Standard Card format for other Completed/Locked Units
                        return Container(
                          margin: const EdgeInsets.only(bottom: 16.0),
                          padding: const EdgeInsets.all(18.0),
                          decoration: BoxDecoration(
                            color: unit.isLocked ? Colors.white.withOpacity(0.6) : Colors.white,
                            borderRadius: BorderRadius.circular(24.0),
                            border: Border.all(
                              color: unit.isLocked
                                  ? AppTheme.cardBorder.withOpacity(0.5)
                                  : AppTheme.cardBorder,
                              width: 1.5,
                            ),
                          ),
                          child: Opacity(
                            opacity: unit.isLocked ? 0.6 : 1.0,
                            child: Row(
                              children: [
                                // Icon Box
                                Container(
                                  width: 48,
                                  height: 48,
                                  decoration: BoxDecoration(
                                    color: unit.isLocked
                                        ? const Color(0xFFECE7FC)
                                        : AppTheme.lightPurpleBg,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Center(
                                    child: Icon(
                                      unit.isLocked
                                          ? Icons.lock_rounded
                                          : Icons.check_circle_rounded,
                                      color: unit.isLocked
                                          ? AppTheme.textLight
                                          : const Color(0xFF2ECC71),
                                      size: 24,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 16),
                                // Text Content
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Unit ${unit.number}: ${unit.title}',
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 15,
                                          color: unit.isLocked
                                              ? AppTheme.textMedium
                                              : AppTheme.textDark,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        unit.isLocked
                                            ? 'Prerequisites not met'
                                            : 'Completed • 100% finished',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: unit.isLocked
                                              ? AppTheme.textLight
                                              : const Color(0xFF2ECC71),
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                if (!unit.isLocked)
                                  IconButton(
                                    icon: const Icon(
                                      Icons.arrow_forward_ios_rounded,
                                      color: AppTheme.primaryPurple,
                                      size: 16,
                                    ),
                                    onPressed: () {
                                      Navigator.pushNamed(
                                        context,
                                        '/pdfs',
                                        arguments: {
                                          'branch': branchName,
                                          'semester': semesterName,
                                          'unit': 'Unit ${unit.number}',
                                        },
                                      );
                                    },
                                  ),
                              ],
                            ),
                          ),
                        );
                      }
                    }),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
