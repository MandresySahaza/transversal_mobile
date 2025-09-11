import 'package:flutter/material.dart';

class BottomMenu extends StatelessWidget {
  final String currentScreen;
  final Function(String) onMenuTap;

  const BottomMenu({
    super.key,
    required this.currentScreen,
    required this.onMenuTap,
  });

  @override
  Widget build(BuildContext context) {
    const Color secondaryColor = Color.fromRGBO(53, 129, 135, 1);
    const Color inactiveColor = Colors.grey;

    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 15,
            offset: const Offset(0, 5),
          )
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // Menu Accueil
          MenuOption(
            icon: Icons.home,
            label: 'Accueil',
            color: currentScreen == 'dashboard' ? secondaryColor : inactiveColor,
            isActive: currentScreen == 'dashboard',
            onTap: () => onMenuTap('dashboard'),
          ),

          // Menu Signaler (inactif pour le moment)
          MenuOption(
            icon: Icons.report_problem,
            label: 'Signaler',
            color: currentScreen == 'report' ? secondaryColor : inactiveColor,
            isActive: currentScreen == 'report',
            onTap: () => onMenuTap('report'),
          ),

          // Menu Itinéraire (inactif pour le moment)
          MenuOption(
            icon: Icons.directions,
            label: 'Itinéraire',
            color: currentScreen == 'directions' ? secondaryColor : inactiveColor,
            isActive: currentScreen == 'directions',
            onTap: () => onMenuTap('directions'),
          ),

          // Menu Profile (inactif pour le moment)
          MenuOption(
            icon: Icons.person,
            label: 'Profile',
            color: currentScreen == 'profile' ? secondaryColor : inactiveColor,
            isActive: currentScreen == 'profile',
            onTap: () => onMenuTap('profile'),
          ),
        ],
      ),
    );
  }
}

class MenuOption extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final bool isActive;
  final VoidCallback onTap;

  const MenuOption({
    super.key,
    required this.icon,
    required this.label,
    required this.color,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 55,
            height: 55,
            decoration: BoxDecoration(
              color: isActive ? color.withOpacity(0.15) : Colors.transparent,
              shape: BoxShape.circle,
              border: Border.all(
                color: isActive ? color : Colors.transparent,
                width: isActive ? 2 : 0,
              ),
            ),
            child: Icon(
              icon,
              size: 26,
              color: color,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontWeight: isActive ? FontWeight.bold : FontWeight.w600,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}