import 'package:material_ui/material_ui.dart';

class SidebarItem extends StatelessWidget {

  final String title;
  final IconData icon;
  final bool selected;
  final VoidCallback? onTap;

  const SidebarItem({
    super.key,
    required this.title,
    required this.icon,
    this.selected = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,

      child: Container(
        margin: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 5,
        ),

        padding: const EdgeInsets.all(12),

        decoration: BoxDecoration(
          color: selected
              ? const Color(0xFFFFB43B)
              : Colors.transparent,

          borderRadius: BorderRadius.circular(15),
        ),

        child: Row(
          children: [

            Icon(
              icon,
              color: Colors.white,
              size: 23,
            ),

            const SizedBox(width: 15),

            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
