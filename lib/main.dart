import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/sign_in_screen.dart';
import 'screens/register_screen.dart';
import 'screens/main_shell.dart';
import 'screens/quote_screen.dart';
import 'screens/report_fault_screen.dart';
import 'screens/project_detail_screen.dart';

void main() => runApp(const RitisApp());

class RitisApp extends StatelessWidget {
  const RitisApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RITIS',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      initialRoute: '/signin',
      routes: {
        '/signin': (_) => const SignInScreen(),
        '/register': (_) => const RegisterScreen(),
        '/home': (_) => const MainShell(),
        '/quote': (_) => const QuoteScreen(),
        '/fault': (_) => const ReportFaultScreen(),
        '/project': (_) => const ProjectDetailScreen(),
      },
    );
  }
}
