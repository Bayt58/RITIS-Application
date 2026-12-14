import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'home_screen.dart';
import 'ai_chat_screen.dart';
import 'solutions_screen.dart';
import 'projects_screen.dart';
import 'profile_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});
  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;
  void goTo(int i) => setState(() => _index = i);
  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(onOpenChat: () => goTo(1), onSeeProjects: () => goTo(3)),
      const AiChatScreen(),
      const SolutionsScreen(),
      const ProjectsScreen(),
      const ProfileScreen(),
    ];
    return Scaffold(
      body: IndexedStack(index: _index, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: goTo,
        backgroundColor: AppColors.surface,
        indicatorColor: AppColors.primary.withOpacity(.15),
        height: 64,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.auto_awesome_outlined), label: 'AI chat'),
          NavigationDestination(icon: Icon(Icons.grid_view_outlined), label: 'Solutions'),
          NavigationDestination(icon: Icon(Icons.folder_outlined), label: 'Projects'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }
}
