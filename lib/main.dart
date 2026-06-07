import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'theme.dart';
import 'screens/get_started_screen.dart';
import 'screens/login_screen.dart';
import 'screens/branches_screen.dart';
import 'screens/semesters_screen.dart';
import 'screens/units_screen.dart';
import 'screens/subjects_screen.dart';
import 'screens/pdf_list_screen.dart';
import 'screens/pdf_viewer_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
    statusBarBrightness: Brightness.light,
    systemNavigationBarColor: Colors.transparent,
    systemNavigationBarIconBrightness: Brightness.dark,
  ));
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EduPDF System Portal',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      
      // Starting route
      initialRoute: '/',
      
      // Application screen routing table
      routes: {
        '/': (context) => const GetStartedScreen(),
        '/login': (context) => const LoginScreen(),
        '/branches': (context) => const BranchesScreen(),
        '/semesters': (context) => const SemestersScreen(),
        '/subjects': (context) => const SubjectsScreen(),
        '/units': (context) => const UnitsScreen(),
        '/pdfs': (context) => const PDFListScreen(),
        '/pdf_viewer': (context) => const PDFViewerScreen(),
      },
    );
  }
}
