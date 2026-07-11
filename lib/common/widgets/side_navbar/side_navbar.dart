import 'package:flutter/material.dart';

class SideNavbar extends StatelessWidget {
  const SideNavbar({super.key});

  @override
  Widget build(BuildContext context) {
    return NavigationRail(
      destinations: [
        NavigationRailDestination(
            icon: Icon(Icons.shopping_cart_outlined),
            label: Text('Kasir'),
            selectedIcon: Icon(Icons.shopping_cart_rounded)),
        NavigationRailDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book),
            label: Text('Laporan')),
      ],
      selectedIndex: 1,
      useIndicator: true,
      labelType: NavigationRailLabelType.all,
      groupAlignment: 0,
    );
  }
}
