import 'package:firebase_auth/firebase_auth.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'sidebar_item.dart';

class DashboardSidebar extends StatelessWidget {
  final String selectedPage;

  const DashboardSidebar({
    super.key,
    this.selectedPage = 'Dashboard',
  });

  Future<void> _logout(BuildContext context) async {
    await FirebaseAuth.instance.signOut();

    if (!context.mounted) return;

    context.go('/login');
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 264,
      decoration: BoxDecoration(
        color: const Color(0xFF064B68).withValues(alpha: 0.95),
        borderRadius: const BorderRadius.only(
          topRight: Radius.circular(25),
          bottomRight: Radius.circular(25),
        ),
      ),
      child: Column(
        children: [
          // Sidebar header
          const Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              children: [
                SizedBox(height: 8),
                Text(
                  'DevPet',
                  style: TextStyle(
                    fontSize: 27,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Text(
                  'Code • Learn • Grow',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),

          const Divider(color: Colors.white24),

          // Navigation items
          SidebarItem(
            title: 'Dashboard',
            icon: Icons.home,
            selected: selectedPage == 'Dashboard',
          ),

          SidebarItem(
            title: 'Learn',
            icon: Icons.menu_book,
            selected: selectedPage == 'Learn',
            onTap: () => context.push('/learn'),
          ),

          SidebarItem(
            title: 'Problems',
            icon: Icons.code,
            selected: selectedPage == 'Problems',
            onTap: () => context.push('/problems'),
          ),

          SidebarItem(
            title: 'Projects',
            icon: Icons.folder_outlined,
            selected: selectedPage == 'Projects',
            onTap: () => context.push('/build'),
          ),

          const Spacer(),
          const Divider(color: Colors.white24),

          // Logout
          SidebarItem(
            title: 'Logout',
            icon: Icons.logout,
            selected: false,
            onTap: () => _logout(context),
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}