import 'package:flutter/material.dart';
import '../theme.dart';

class PDFViewerScreen extends StatefulWidget {
  const PDFViewerScreen({super.key});

  @override
  State<PDFViewerScreen> createState() => _PDFViewerScreenState();
}

class _PDFViewerScreenState extends State<PDFViewerScreen> {
  int currentPage = 1;
  double scale = 1.0;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      // Calculate which page we are currently scrolling on
      final offset = _scrollController.offset;
      final maxScroll = _scrollController.position.maxScrollExtent;
      if (maxScroll > 0) {
        final double pageHeight = maxScroll / 2.0;
        final int calculatedPage = (offset / pageHeight).round() + 1;
        if (calculatedPage != currentPage && calculatedPage >= 1 && calculatedPage <= 3) {
          setState(() {
            currentPage = calculatedPage;
          });
        }
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final String pdfTitle = ModalRoute.of(context)?.settings.arguments as String? ?? 'Chapter 2.1 - Core Theoretical Architecture.pdf';

    return Scaffold(
      backgroundColor: const Color(0xFF535063), // Solid professional PDF background (grey/slate)
      appBar: AppBar(
        backgroundColor: AppTheme.primaryPurple,
        foregroundColor: Colors.white,
        elevation: 4,
        title: Text(
          pdfTitle.replaceAll('.pdf', ''),
          style: const TextStyle(fontSize: 15.0, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search_rounded),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Search tool is not configured for mock files.')),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.bookmark_border_rounded),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Added to bookmarks!')),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Simulated PDF Canvas Area
          Expanded(
            child: InteractiveViewer(
              minScale: 0.5,
              maxScale: 3.0,
              scaleEnabled: true,
              panEnabled: true,
              child: SingleChildScrollView(
                controller: _scrollController,
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 20.0),
                child: Column(
                  children: [
                    // Page 1
                    buildSimulatedPage(
                      pageNumber: 1,
                      content: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'SECTION 2.1: INTRODUCTORY FUNDAMENTALS',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w900,
                              color: AppTheme.primaryPurple,
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Divider(color: AppTheme.cardBorder, thickness: 1.5),
                          const SizedBox(height: 12),
                          const Text(
                            '1. General Architecture & Design',
                            style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppTheme.textDark),
                          ),
                          const SizedBox(height: 6),
                          const Text(
                            'This syllabus section explores the relationship between computational layers and client nodes. A system is characterized by its processing models and network topologies. For optimized performance, engineers must balance bandwidth constraints against algorithmic complexity.',
                            style: TextStyle(fontSize: 13, height: 1.4, color: AppTheme.textMedium),
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            'Key Principles to Remember:',
                            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppTheme.textDark),
                          ),
                          const SizedBox(height: 8),
                          buildBulletItem('Modular decoupling reduces interdependency leaks.'),
                          buildBulletItem('Caching frequently accessed units improves access speeds by up to 60%.'),
                          buildBulletItem('System state must be serialized across thread boundaries safely.'),
                          const SizedBox(height: 16),
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: AppTheme.lightPurpleBg,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: AppTheme.cardBorder),
                            ),
                            child: const Text(
                              'Equation 2.1.1 (Complexity Upper Bound):\nO(N log N) + O(E log V) -> O((N+E) log V)',
                              style: TextStyle(
                                fontFamily: 'monospace',
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                                color: AppTheme.primaryPurple,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    
                    // Page 2
                    buildSimulatedPage(
                      pageNumber: 2,
                      content: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'SECTION 2.2: ARCHITECTURE DIAGRAMS & CODE',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                              color: AppTheme.primaryPurple,
                            ),
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'Figure 2.1: Microservice Communication Pipeline',
                            style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppTheme.textDark),
                          ),
                          const SizedBox(height: 12),
                          
                          // Custom Painter/Layout representing a flowchart
                          Container(
                            height: 100,
                            decoration: BoxDecoration(
                              color: const Color(0xFFF9F9FB),
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: AppTheme.cardBorder),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                buildFlowBlock('Client UI', AppTheme.primaryPurple),
                                const Icon(Icons.arrow_forward_rounded, color: AppTheme.textLight),
                                buildFlowBlock('API Gateway', const Color(0xFF00CEC9)),
                                const Icon(Icons.arrow_forward_rounded, color: AppTheme.textLight),
                                buildFlowBlock('Database', AppTheme.accentOrange),
                              ],
                            ),
                          ),
                          
                          const SizedBox(height: 20),
                          const Text(
                            '2. Code Implementation Reference',
                            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppTheme.textDark),
                          ),
                          const SizedBox(height: 8),
                          // Simulated code block
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: const Color(0xFF1E1E24),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Text(
                              'class CoreNode {\n  final String id;\n  bool isActive = false;\n\n  CoreNode(this.id);\n\n  void process() {\n    isActive = true;\n    print("Processing node: \$id");\n  }\n}',
                              style: TextStyle(
                                fontFamily: 'monospace',
                                color: Color(0xFFA6E22E),
                                fontSize: 11,
                                height: 1.3,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Page 3
                    buildSimulatedPage(
                      pageNumber: 3,
                      content: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'SECTION 2.3: CURRICULUM QUESTIONS & EXERCISES',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                              color: AppTheme.primaryPurple,
                            ),
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'Practice Questions for Exam Preparation:',
                            style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppTheme.textDark),
                          ),
                          const SizedBox(height: 12),
                          
                          // Standard table of assessment questions
                          Table(
                            border: TableBorder.all(color: AppTheme.cardBorder, borderRadius: BorderRadius.circular(8)),
                            columnWidths: const {
                              0: FlexColumnWidth(1.2),
                              1: FlexColumnWidth(3.0),
                              2: FlexColumnWidth(1.0),
                            },
                            children: const [
                              TableRow(
                                decoration: BoxDecoration(color: AppTheme.lightPurpleBg),
                                children: [
                                  Padding(padding: EdgeInsets.all(8.0), child: Text('Q#', style: TextStyle(fontWeight: FontWeight.bold))),
                                  Padding(padding: EdgeInsets.all(8.0), child: Text('Question Description', style: TextStyle(fontWeight: FontWeight.bold))),
                                  Padding(padding: EdgeInsets.all(8.0), child: Text('Marks', style: TextStyle(fontWeight: FontWeight.bold))),
                                ],
                              ),
                              TableRow(
                                children: [
                                  Padding(padding: EdgeInsets.all(8.0), child: Text('Q 1.')),
                                  Padding(padding: EdgeInsets.all(8.0), child: Text('Distinguish between structured and unstructured models with appropriate diagrams.')),
                                  Padding(padding: EdgeInsets.all(8.0), child: Text('10M')),
                                ],
                              ),
                              TableRow(
                                children: [
                                  Padding(padding: EdgeInsets.all(8.0), child: Text('Q 2.')),
                                  Padding(padding: EdgeInsets.all(8.0), child: Text('Prove the upper bound complexity of logarithmic searches.')),
                                  Padding(padding: EdgeInsets.all(8.0), child: Text('5M')),
                                ],
                              ),
                            ],
                          ),
                          
                          const Spacer(),
                          const Align(
                            alignment: Alignment.center,
                            child: Text(
                              '--- End of Lesson Chapter ---',
                              style: TextStyle(color: AppTheme.textLight, fontSize: 12, fontStyle: FontStyle.italic),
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

          // Bottom Control Overlay
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: Colors.grey.shade300, width: 1)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Zoom details
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.remove_circle_outline_rounded, color: AppTheme.textMedium),
                      onPressed: () {
                        setState(() {
                          if (scale > 0.6) scale -= 0.2;
                        });
                      },
                    ),
                    Text(
                      'Scale: ${(scale * 100).round()}%',
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: AppTheme.textDark),
                    ),
                    IconButton(
                      icon: const Icon(Icons.add_circle_outline_rounded, color: AppTheme.textMedium),
                      onPressed: () {
                        setState(() {
                          if (scale < 2.0) scale += 0.2;
                        });
                      },
                    ),
                  ],
                ),
                // Page indicator
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 6.0),
                  decoration: BoxDecoration(
                    color: AppTheme.lightPurpleBg,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'Page $currentPage of 3',
                    style: const TextStyle(
                      color: AppTheme.primaryPurple,
                      fontWeight: FontWeight.bold,
                      fontSize: 12.0,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Helper to draw single white paper page of document
  Widget buildSimulatedPage({required int pageNumber, required Widget content}) {
    return Container(
      width: double.infinity,
      height: 480 * scale,
      padding: const EdgeInsets.all(24.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(4.0),
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: content),
          const SizedBox(height: 8),
          const Divider(color: AppTheme.cardBorder),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'EduPDF Academic Library',
                style: TextStyle(color: AppTheme.textLight, fontSize: 10, fontWeight: FontWeight.bold),
              ),
              Text(
                'Page $pageNumber',
                style: const TextStyle(color: AppTheme.textLight, fontSize: 10, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Bullet point builder
  Widget buildBulletItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('• ', style: TextStyle(fontWeight: FontWeight.bold, color: AppTheme.primaryPurple, fontSize: 14)),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 13, color: AppTheme.textMedium),
            ),
          ),
        ],
      ),
    );
  }

  // Flowchart block builder
  Widget buildFlowBlock(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color, width: 1.5),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.bold,
          fontSize: 11,
        ),
      ),
    );
  }
}
