import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          children: const [
            DrawerHeaderWidget(),

            SizedBox(height: 10),

            DrawerItem(
              icon: 'assets/images/element-6.png',
              text: 'Crear nueva cuenta',
            ),
            DrawerItem(
              icon: 'assets/images/element-6.png',
              text: 'Iniciar sesión',
            ),

            Divider(),

            DrawerSectionTitle(text: 'SECCIONES'),
            DrawerItem(icon: 'assets/images/element-1.png', text: 'Tendencia'),
            DrawerItem(
              icon: 'assets/images/element-2.png',
              text: 'Salón Estelar',
            ),
            DrawerItem(
              icon: 'assets/images/element-3.png',
              text: 'Eventos oficiales',
            ),
            DrawerItem(
              icon: 'assets/images/element-4.png',
              text: 'Álbumes POV',
            ),
            DrawerItem(
              icon: 'assets/images/element-5.png',
              text: 'Sistema anti-spoiler',
            ),
            DrawerItem(icon: 'assets/images/element-6.png', text: 'Clubes'),

            Divider(),

            DrawerSectionTitle(text: 'PLAZAS'),
            DrawerCheckboxItem(text: 'Aprendices'),
            DrawerCheckboxItem(text: 'Tecnólogos'),
            DrawerCheckboxItem(text: 'Financieros'),
            DrawerCheckboxItem(text: 'Críticos'),
          ],
        ),
      ),
    );
  }
}

class DrawerItem extends StatelessWidget {

  const DrawerItem({super.key, required this.icon, required this.text});
  final String icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Image.asset(icon),
      title: Text(text, style: const TextStyle(color: Colors.white)),
      onTap: () {},
    );
  }
}

class DrawerSectionTitle extends StatelessWidget {

  const DrawerSectionTitle({super.key, required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white70,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class DrawerCheckboxItem extends StatelessWidget {

  const DrawerCheckboxItem({super.key, required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Checkbox(value: false, onChanged: (_) {}),
        Text(text, style: const TextStyle(color: Colors.white)),
      ],
    );
  }
}

class DrawerHeaderWidget extends StatelessWidget {
  const DrawerHeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        CircleAvatar(radius: 24),
        SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Espectador',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              '@espectador',
              style: TextStyle(color: Colors.white70, fontSize: 12),
            ),
          ],
        ),
      ],
    );
  }
}
