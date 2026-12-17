import 'package:flutter/material.dart';

import 'sidebar_item.dart';

class DashboardSidebar extends StatelessWidget {
  final String selectedPage;

  const DashboardSidebar({
    super.key,
    this.selectedPage = 'Dashboard',
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 264,

      decoration: BoxDecoration(
        color: const Color(0xFF064B68).withOpacity(0.95),

        borderRadius: const BorderRadius.only(
          topRight: Radius.circular(25),
          bottomRight: Radius.circular(25),
        ),
      ),

      child: Column(
        children: [

          // DevPet logo and title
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

          const Divider(
            color: Colors.white24,
          ),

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
          ),

          SidebarItem(
            title: 'Problems',
            icon: Icons.code,
            selected: selectedPage == 'Problems',
          ),

          SidebarItem(
            title: 'Projects',
            icon: Icons.folder_outlined,
            selected: selectedPage == 'Projects',
          ),
        ],
      ),
    );
  }
}
