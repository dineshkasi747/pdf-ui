import 'package:flutter/material.dart';
import '../theme.dart';

class Subject {
  final String code;
  final String title;
  final String type; // 'Theory' or 'Practical'
  final int l;
  final int t;
  final int p;
  final double credits;
  final IconData icon;
  final Color themeColor;

  const Subject({
    required this.code,
    required this.title,
    required this.type,
    required this.l,
    required this.t,
    required this.p,
    required this.credits,
    required this.icon,
    required this.themeColor,
  });
}

class SubjectsScreen extends StatefulWidget {
  const SubjectsScreen({super.key});

  @override
  State<SubjectsScreen> createState() => _SubjectsScreenState();
}

class _SubjectsScreenState extends State<SubjectsScreen> {
  bool _isSubjectsTab = true; // false for Scheme

  // Semester 1 Mock Data (Matching Screenshot)
  final List<Subject> semester1Subjects = const [
    Subject(
      code: '22BM1102',
      title: 'Multivariable Calculus',
      type: 'Theory',
      l: 3,
      t: 0,
      p: 0,
      credits: 3,
      icon: Icons.functions_rounded,
      themeColor: Color(0xFF7B61FF),
    ),
    Subject(
      code: '22BC1101',
      title: 'Engineering Chemistry',
      type: 'Theory',
      l: 3,
      t: 0,
      p: 0,
      credits: 3,
      icon: Icons.science_rounded,
      themeColor: Color(0xFF2ECC71),
    ),
    Subject(
      code: '22HE1101',
      title: 'Communicative English',
      type: 'Theory',
      l: 3,
      t: 0,
      p: 0,
      credits: 3,
      icon: Icons.chat_bubble_outline_rounded,
      themeColor: Color(0xFFFF9F43),
    ),
    Subject(
      code: '22EE11D3',
      title: 'Basic Electrical and Electronics Engineering',
      type: 'Theory',
      l: 3,
      t: 0,
      p: 0,
      credits: 3,
      icon: Icons.memory_rounded,
      themeColor: Color(0xFFFF4D4D),
    ),
    Subject(
      code: '22ES11ED',
      title: 'Engineering Drawing',
      type: 'Practical',
      l: 1,
      t: 0,
      p: 4,
      credits: 3,
      icon: Icons.architecture_rounded,
      themeColor: Color(0xFF29B6F6),
    ),
    Subject(
      code: '22BC1102',
      title: 'Engineering Chemistry Lab',
      type: 'Practical',
      l: 0,
      t: 0,
      p: 3,
      credits: 1.5,
      icon: Icons.biotech_rounded,
      themeColor: Color(0xFF9B5DE5),
    ),
    Subject(
      code: '22HE1102',
      title: 'Communicative English Lab',
      type: 'Practical',
      l: 0,
      t: 0,
      p: 3,
      credits: 1.5,
      icon: Icons.headset_mic_rounded,
      themeColor: Color(0xFFFF9F43),
    ),
    Subject(
      code: '22CS1101',
      title: 'IT Essentials and Python Programming LAB',
      type: 'Practical',
      l: 0,
      t: 0,
      p: 3,
      credits: 1.5,
      icon: Icons.code_rounded,
      themeColor: Color(0xFF2ECC71),
    ),
  ];

  // Semester 2 Mock Data
  final List<Subject> semester2Subjects = const [
    Subject(
      code: '22BM1103',
      title: 'ODE & Vector Calculus',
      type: 'Theory',
      l: 3,
      t: 0,
      p: 0,
      credits: 3,
      icon: Icons.calculate_rounded,
      themeColor: Color(0xFF7B61FF),
    ),
    Subject(
      code: '22BP1101',
      title: 'Engineering Physics',
      type: 'Theory',
      l: 3,
      t: 0,
      p: 0,
      credits: 3,
      icon: Icons.flare_rounded,
      themeColor: Color(0xFF29B6F6),
    ),
    Subject(
      code: '22ES11ME',
      title: 'Basic Mechanical Engineering',
      type: 'Theory',
      l: 3,
      t: 0,
      p: 0,
      credits: 3,
      icon: Icons.settings_rounded,
      themeColor: Color(0xFFFF9F43),
    ),
    Subject(
      code: '22CS1102',
      title: 'Data Structures & Algorithms',
      type: 'Theory',
      l: 3,
      t: 0,
      p: 0,
      credits: 3,
      icon: Icons.account_tree_rounded,
      themeColor: Color(0xFF2ECC71),
    ),
    Subject(
      code: '22BP1102',
      title: 'Physics Lab',
      type: 'Practical',
      l: 0,
      t: 0,
      p: 3,
      credits: 1.5,
      icon: Icons.opacity_rounded,
      themeColor: Color(0xFF29B6F6),
    ),
    Subject(
      code: '22CS1103',
      title: 'Data Structures Lab',
      type: 'Practical',
      l: 0,
      t: 0,
      p: 3,
      credits: 1.5,
      icon: Icons.terminal_rounded,
      themeColor: Color(0xFF2ECC71),
    ),
  ];

  // Semester 3 Mock Data
  final List<Subject> semester3Subjects = const [
    Subject(
      code: '22CS1201',
      title: 'Discrete Mathematics',
      type: 'Theory',
      l: 3,
      t: 0,
      p: 0,
      credits: 3,
      icon: Icons.grain_rounded,
      themeColor: Color(0xFF7B61FF),
    ),
    Subject(
      code: '22CS1202',
      title: 'Database Management Systems',
      type: 'Theory',
      l: 3,
      t: 0,
      p: 0,
      credits: 3,
      icon: Icons.storage_rounded,
      themeColor: Color(0xFF2ECC71),
    ),
    Subject(
      code: '22CS1203',
      title: 'Operating Systems',
      type: 'Theory',
      l: 3,
      t: 0,
      p: 0,
      credits: 3,
      icon: Icons.computer_rounded,
      themeColor: Color(0xFF29B6F6),
    ),
    Subject(
      code: '22CS1204',
      title: 'Computer Organization',
      type: 'Theory',
      l: 3,
      t: 0,
      p: 0,
      credits: 3,
      icon: Icons.developer_board_rounded,
      themeColor: Color(0xFFFF4D4D),
    ),
    Subject(
      code: '22CS1205',
      title: 'DBMS Lab',
      type: 'Practical',
      l: 0,
      t: 0,
      p: 3,
      credits: 1.5,
      icon: Icons.dns_rounded,
      themeColor: Color(0xFF2ECC71),
    ),
    Subject(
      code: '22CS1206',
      title: 'Operating Systems Lab',
      type: 'Practical',
      l: 0,
      t: 0,
      p: 3,
      credits: 1.5,
      icon: Icons.settings_system_daydream_rounded,
      themeColor: Color(0xFF29B6F6),
    ),
  ];

  List<Subject> _getSubjectsForSemester(String semester) {
    if (semester.contains('1')) return semester1Subjects;
    if (semester.contains('2')) return semester2Subjects;
    if (semester.contains('3')) return semester3Subjects;
    // Default to Semester 1 structure
    return semester1Subjects;
  }

  @override
  Widget build(BuildContext context) {
    final Map<String, String> args = (ModalRoute.of(context)?.settings.arguments as Map<String, String>?) ?? {
      'branch': 'Computer Science',
      'semester': 'Semester 1',
    };

    final String branchName = args['branch']!;
    final String semesterName = args['semester']!;

    final List<Subject> subjects = _getSubjectsForSemester(semesterName);

    // Dynamic Calculations
    final double totalCredits = subjects.fold(0.0, (prev, element) => prev + element.credits);
    final int totalL = subjects.fold(0, (prev, element) => prev + element.l);
    final int totalT = subjects.fold(0, (prev, element) => prev + element.t);
    final int totalP = subjects.fold(0, (prev, element) => prev + element.p);
    final int coursesCount = subjects.length;

    // Split Theory / Practical Credits for stats
    final double theoryCredits = subjects
        .where((s) => s.type == 'Theory')
        .fold(0.0, (prev, element) => prev + element.credits);
    final double practicalCredits = subjects
        .where((s) => s.type == 'Practical')
        .fold(0.0, (prev, element) => prev + element.credits);

    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFD),
      body: SafeArea(
        child: Column(
          children: [
            // Top header action bar (status bar removed)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
              child: Row(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      border: Border.all(color: AppTheme.cardBorder, width: 1.5),
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back_ios_new_rounded, color: AppTheme.textDark, size: 18),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          semesterName,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w900,
                            color: AppTheme.textDark,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'B.Tech CSE ($branchName)',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppTheme.textMedium,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // PDF download / view button
                  GestureDetector(
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Downloading Semester Syllabus PDF...'),
                          behavior: SnackBarBehavior.floating,
                          backgroundColor: AppTheme.primaryPurple,
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 8.0),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16.0),
                        border: Border.all(color: AppTheme.cardBorder, width: 1.5),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.picture_as_pdf_rounded, color: AppTheme.primaryPurple, size: 16),
                          SizedBox(width: 6),
                          Text(
                            'PDF',
                            style: TextStyle(
                              fontWeight: FontWeight.w900,
                              color: AppTheme.primaryPurple,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: ListView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                children: [
                  const SizedBox(height: 12),
                  // Banner Card
                  Container(
                    width: double.infinity,
                    height: 165,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Color(0xFFF3EFFF),
                          Color(0xFFE8DFFF),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(32.0),
                      border: Border.all(color: const Color(0xFFE2D6FF), width: 1.5),
                    ),
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Positioned(
                          left: 20,
                          top: 18,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(8.0),
                                    decoration: const BoxDecoration(
                                      color: Colors.white,
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(
                                      Icons.school_rounded,
                                      color: AppTheme.primaryPurple,
                                      size: 20,
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        semesterName,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w900,
                                          fontSize: 17,
                                          color: AppTheme.textDark,
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                        decoration: BoxDecoration(
                                          color: const Color(0xFFE8E2FF),
                                          borderRadius: BorderRadius.circular(8),
                                        ),
                                        child: Text(
                                          '$coursesCount Subjects',
                                          style: const TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.bold,
                                            color: AppTheme.primaryPurple,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              const SizedBox(height: 20),
                              // Stats grid row
                              Row(
                                children: [
                                  _buildStatItem(Icons.stars_rounded, 'Total Credits', '$totalCredits'),
                                  const SizedBox(width: 8),
                                  _buildStatItem(Icons.menu_book_rounded, 'Theory', theoryCredits.toStringAsFixed(0)),
                                  const SizedBox(width: 8),
                                  _buildStatItem(Icons.biotech_rounded, 'Practical', '$practicalCredits'),
                                  const SizedBox(width: 8),
                                  _buildStatItem(Icons.list_alt_rounded, 'Courses', '$coursesCount'),
                                ],
                              ),
                            ],
                          ),
                        ),
                        // 3D Graduation books photo on right side
                        Positioned(
                          right: 12,
                          bottom: 0,
                          top: 0,
                          width: 130,
                          child: IgnorePointer(
                            child: Image.asset(
                              'assets/login/143_604.png',
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 18),
                  // Segment tab selection
                  Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () => setState(() => _isSubjectsTab = true),
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 13.0),
                            decoration: BoxDecoration(
                              color: _isSubjectsTab ? const Color(0xFF513FE4) : Colors.white,
                              borderRadius: BorderRadius.circular(16.0),
                              border: Border.all(
                                color: _isSubjectsTab ? const Color(0xFF513FE4) : AppTheme.cardBorder,
                                width: 1.5,
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.menu_book_rounded,
                                  color: _isSubjectsTab ? Colors.white : AppTheme.textMedium,
                                  size: 18,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  'Subjects',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14.0,
                                    color: _isSubjectsTab ? Colors.white : AppTheme.textMedium,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: GestureDetector(
                          onTap: () => setState(() => _isSubjectsTab = false),
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 13.0),
                            decoration: BoxDecoration(
                              color: !_isSubjectsTab ? const Color(0xFF513FE4) : Colors.white,
                              borderRadius: BorderRadius.circular(16.0),
                              border: Border.all(
                                color: !_isSubjectsTab ? const Color(0xFF513FE4) : AppTheme.cardBorder,
                                width: 1.5,
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.calendar_today_rounded,
                                  color: !_isSubjectsTab ? Colors.white : AppTheme.textMedium,
                                  size: 16,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  'Scheme',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14.0,
                                    color: !_isSubjectsTab ? Colors.white : AppTheme.textMedium,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),
                  // List title & filter button
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Subjects in this semester',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w900,
                          color: AppTheme.textDark,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: const Color(0xFFECE7FF),
                          borderRadius: BorderRadius.circular(12.0),
                        ),
                        child: const Row(
                          children: [
                            Icon(Icons.filter_list_rounded, color: AppTheme.primaryPurple, size: 14),
                            SizedBox(width: 4),
                            Text(
                              'All',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w900,
                                color: AppTheme.primaryPurple,
                              ),
                            ),
                            SizedBox(width: 2),
                            Icon(Icons.keyboard_arrow_down_rounded, color: AppTheme.primaryPurple, size: 14),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),
                  // Subject cards stream
                  ...List.generate(subjects.length, (index) {
                    final subject = subjects[index];
                    return GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          '/units',
                          arguments: {
                            'branch': branchName,
                            'semester': semesterName,
                            'subject': subject.title,
                          },
                        );
                      },
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 12.0),
                        padding: const EdgeInsets.all(12.0),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(24.0),
                          border: Border.all(color: AppTheme.cardBorder, width: 1.5),
                        ),
                        child: Row(
                          children: [
                            // Icon circular badge
                            Container(
                              padding: const EdgeInsets.all(10.0),
                              decoration: BoxDecoration(
                                color: subject.themeColor.withOpacity(0.08),
                                borderRadius: BorderRadius.circular(16.0),
                              ),
                              child: Icon(
                                subject.icon,
                                color: subject.themeColor,
                                size: 24,
                              ),
                            ),
                            const SizedBox(width: 12),
                            // Subject Code & Title & Type Tag
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    subject.code,
                                    style: TextStyle(
                                      fontSize: 10.5,
                                      fontWeight: FontWeight.w900,
                                      color: subject.themeColor,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    subject.title,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w800,
                                      color: AppTheme.textDark,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                    decoration: BoxDecoration(
                                      color: subject.themeColor.withOpacity(0.08),
                                      borderRadius: BorderRadius.circular(6.0),
                                    ),
                                    child: Text(
                                      subject.type,
                                      style: TextStyle(
                                        fontSize: 9.5,
                                        fontWeight: FontWeight.w900,
                                        color: subject.themeColor,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            // L T P & Credits values table
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Row(
                                  children: [
                                    _buildLtpItem('L', '${subject.l}'),
                                    const SizedBox(width: 8),
                                    _buildLtpItem('T', '${subject.t}'),
                                    const SizedBox(width: 8),
                                    _buildLtpItem('P', '${subject.p}'),
                                  ],
                                ),
                                const SizedBox(height: 12),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    const Text(
                                      'Credits',
                                      style: TextStyle(
                                        fontSize: 9.5,
                                        color: AppTheme.textLight,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      '${subject.credits}',
                                      style: const TextStyle(
                                        fontSize: 14.0,
                                        color: AppTheme.textDark,
                                        fontWeight: FontWeight.w900,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  }),

                  const SizedBox(height: 4),
                  // Total summary row at bottom of list
                  Container(
                    margin: const EdgeInsets.only(bottom: 24.0),
                    padding: const EdgeInsets.all(14.0),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF3EFFF),
                      borderRadius: BorderRadius.circular(20.0),
                      border: Border.all(color: const Color(0xFFE2D6FF), width: 1.5),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Row(
                          children: [
                            Icon(Icons.stars_rounded, color: AppTheme.primaryPurple, size: 20),
                            SizedBox(width: 8),
                            Text(
                              'Total',
                              style: TextStyle(
                                fontSize: 14.5,
                                fontWeight: FontWeight.w900,
                                color: AppTheme.textDark,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            _buildTotalLtp('L', '$totalL'),
                            const SizedBox(width: 14),
                            _buildTotalLtp('T', '$totalT'),
                            const SizedBox(width: 14),
                            _buildTotalLtp('P', '$totalP'),
                            const SizedBox(width: 20),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                const Text(
                                  'Credits',
                                  style: TextStyle(
                                    fontSize: 9.5,
                                    color: AppTheme.textLight,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  '$totalCredits',
                                  style: const TextStyle(
                                    fontSize: 15.0,
                                    color: AppTheme.textDark,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

    );
  }

  Widget _buildStatItem(IconData icon, String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 6.0),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.6),
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: AppTheme.primaryPurple, size: 12),
              const SizedBox(width: 4),
              Text(
                value,
                style: const TextStyle(
                  fontWeight: FontWeight.w900,
                  fontSize: 11,
                  color: AppTheme.textDark,
                ),
              ),
            ],
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(
              fontSize: 7.5,
              color: AppTheme.textMedium,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLtpItem(String label, String value) {
    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 9.0,
            color: AppTheme.textLight,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: 13.0,
            color: AppTheme.textDark,
            fontWeight: FontWeight.w900,
          ),
        ),
      ],
    );
  }

  Widget _buildTotalLtp(String label, String value) {
    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 9.0,
            color: AppTheme.textLight,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14.0,
            color: AppTheme.textDark,
            fontWeight: FontWeight.w900,
          ),
        ),
      ],
    );
  }


}
