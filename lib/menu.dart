import 'package:flutter/material.dart';
import 'main.dart';
import 'broni.dart';
import 'support.dart';
import 'eda.dart';

class MainMenuScreen extends StatelessWidget {
  const MainMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Главное меню', style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF002555),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      drawer: _buildDrawer(context),
      body: Container(
        color: const Color(0xFF002555),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildMenuButton(
                context,
                icon: Icons.table_restaurant,
                label: 'Забронировать стол',
                onPressed: () => _navigateTo(context, const BookTableScreen()),
              ),
              const SizedBox(height: 20),
              _buildMenuButton(
                context,
                icon: Icons.support_agent,
                label: 'Поддержка',
                onPressed: () => _navigateTo(context, const SupportScreen()),
              ),
              const SizedBox(height: 20),
              _buildMenuButton(
               context,
               icon: Icons.restaurant_menu, // Иконка меню
               label: 'Меню кафе',
               onPressed: () => _navigateTo(context, const CafeMenuScreen()),
),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Color(0xFF002555)),
            child: Text('Меню', style: TextStyle(color: Colors.white, fontSize: 24)),
          ),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('Главная'),
            onTap: () => Navigator.pop(context),
          ),
          ListTile(
            leading: const Icon(Icons.exit_to_app),
            title: const Text('Выйти'),
            onTap: () => Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const MyApp()),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuButton(BuildContext context, {
    required IconData icon,
    required String label,
    required VoidCallback onPressed,
  }) {
    return SizedBox(
      width: 250,
      child: ElevatedButton.icon(
        icon: Icon(icon, size: 30),
        label: Text(label, style: const TextStyle(fontSize: 18)),
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.all(16),
          backgroundColor: const Color(0xFF2799FF),
          foregroundColor: Colors.white,
        ),
      ),
    );
  }

  void _navigateTo(BuildContext context, Widget screen) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
  }
}
