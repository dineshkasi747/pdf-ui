import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../theme.dart';

class StudyPDF {
  final String title;
  final String size;
  final int pages;
  final String description;

  const StudyPDF({
    required this.title,
    required this.size,
    required this.pages,
    required this.description,
  });
}

class PDFListScreen extends StatelessWidget {
  const PDFListScreen({super.key});

  static const List<StudyPDF> pdfs = [
    StudyPDF(
      title: 'Chapter 2.1 - Core Theoretical Architecture.pdf',
      size: '3.8 MB',
      pages: 18,
      description: 'Comprehensive guide covering foundational algorithms, schemas, and processing methods.',
    ),
    StudyPDF(
      title: 'Lecture Notes - Advanced Implementations & Systems.pdf',
      size: '2.1 MB',
      pages: 12,
      description: 'Handwritten and structured lecture notes with visual diagrams and sample problems.',
    ),
    StudyPDF(
      title: 'Tutorial Exercises - Part II (Solutions).pdf',
      size: '1.4 MB',
      pages: 8,
      description: 'Practical workbook with detailed step-by-step solutions to curriculum exercises.',
    ),
    StudyPDF(
      title: 'Formula Sheets & Quick Reference Guide.pdf',
      size: '920 KB',
      pages: 4,
      description: 'A handy summary of key equations, cheat sheets, and definitions for quick revision.',
    ),
    StudyPDF(
      title: 'Past Exam Question Papers (Solved).pdf',
      size: '4.5 MB',
      pages: 24,
      description: 'A collection of the last 3 years of solved semester papers with expert notes.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final Map<String, String> args = (ModalRoute.of(context)?.settings.arguments as Map<String, String>?) ?? {
      'branch': 'Computer Science',
      'semester': 'Semester 3',
      'unit': 'Unit 2',
    };

    final String branchName = args['branch']!;
    final String semesterName = args['semester']!;
    final String unitName = args['unit']!;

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
                            '$semesterName • $unitName',
                            style: context.textTheme.headlineMedium?.copyWith(
                              fontSize: 16,
                              fontWeight: FontWeight.w900,
                              color: AppTheme.primaryPurple,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '$branchName Study Resources',
                            style: const TextStyle(color: AppTheme.textMedium, fontSize: 13),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Title bar showing document total
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
                child: Row(
                  children: [
                    const Icon(Icons.folder_open_rounded, color: AppTheme.primaryPurple, size: 24),
                    const SizedBox(width: 10),
                    Text(
                      'Study Materials (${pdfs.length} PDFs)',
                      style: context.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppTheme.textDark,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Center(
                  child: SvgPicture.asset(
                    'assets/Questions-amico.svg',
                    height: 140.0,
                  ),
                ),
              ),
              const SizedBox(height: 12.0),

              // PDF List view
              Expanded(
                child: ListView.builder(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  itemCount: pdfs.length,
                  itemBuilder: (context, index) {
                    final pdf = pdfs[index];
                    return Container(
                      margin: const EdgeInsets.only(bottom: 16.0),
                      padding: const EdgeInsets.all(16.0),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24.0),
                        border: Border.all(color: AppTheme.cardBorder, width: 1.5),
                        boxShadow: [
                          BoxShadow(
                            color: AppTheme.primaryPurple.withOpacity(0.04),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Top info: PDF Red Icon & File details
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(10.0),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFFECEF),
                                  borderRadius: BorderRadius.circular(16.0),
                                ),
                                child: const Icon(
                                  Icons.picture_as_pdf_rounded,
                                  color: Color(0xFFFF3B5C),
                                  size: 28,
                                ),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      pdf.title,
                                      style: const TextStyle(
                                        color: AppTheme.textDark,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15.0,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      '${pdf.pages} Pages • ${pdf.size}',
                                      style: const TextStyle(
                                        color: AppTheme.textLight,
                                        fontSize: 12.0,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          // Short Description
                          Text(
                            pdf.description,
                            style: const TextStyle(
                              color: AppTheme.textMedium,
                              fontSize: 13.0,
                              height: 1.3,
                            ),
                          ),
                          const SizedBox(height: 16),
                          // Action buttons
                          Row(
                            children: [
                              Expanded(
                                child: OutlinedButton.icon(
                                  onPressed: () {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text('Downloading "${pdf.title}"...'),
                                        behavior: SnackBarBehavior.floating,
                                        backgroundColor: AppTheme.primaryPurple,
                                      ),
                                    );
                                  },
                                  style: OutlinedButton.styleFrom(
                                    side: const BorderSide(color: AppTheme.cardBorder, width: 1.5),
                                    padding: const EdgeInsets.symmetric(vertical: 12),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                  ),
                                  icon: const Icon(Icons.download_rounded, size: 18, color: AppTheme.textDark),
                                  label: const Text(
                                    'Download',
                                    style: TextStyle(color: AppTheme.textDark, fontWeight: FontWeight.bold, fontSize: 13),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: ElevatedButton.icon(
                                  onPressed: () {
                                    Navigator.pushNamed(
                                      context,
                                      '/pdf_viewer',
                                      arguments: pdf.title,
                                    );
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppTheme.primaryPurple,
                                    foregroundColor: Colors.white,
                                    padding: const EdgeInsets.symmetric(vertical: 12),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                  ),
                                  icon: const Icon(Icons.chrome_reader_mode_rounded, size: 18),
                                  label: const Text(
                                    'Read Now',
                                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                                  ),
                                ),
                              ),
                            ],
                          ),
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
