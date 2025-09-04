import 'package:flutter/material.dart';

class SideMenu extends StatelessWidget {
  const SideMenu({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          const DrawerHeader(
            child: Text("Design System Example"),
          ),
          DrawerListTile(
            title: "Icones",
            onTap: () {},
          ),
          DrawerListTile(
            title: "Tipografia",
            onTap: () {},
          ),
          DrawerListTile(
            title: "Tokens",
            onTap: () {},
          ),
          DrawerListTile(
            title: "Componentes",
            onTap: () {},
          ),
        ],
      ),
    );
  }
}

class DrawerListTile extends StatelessWidget {
  const DrawerListTile({
    Key? key,
    required this.title,
    required this.onTap,
  }) : super(key: key);

  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      horizontalTitleGap: 0.0,
      title: Text(
        title,
      ),
    );
  }
}
