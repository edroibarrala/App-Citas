import 'package:flutter/material.dart';
import 'add_cita.dart';
import 'add_persona.dart';
import 'hoy_view.dart';
import 'view_citas.dart';
import 'view_personas.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Página Principal'),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            DrawerHeader(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Icon(Icons.calendar_today, color: Colors.white, size: 40),
                  SizedBox(height: 10),
                  Text(
                    'Menú de Citas',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            _buildDrawerItem(
              icon: Icons.today_outlined,
              text: 'Hoy y Próximas Citas',
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (context) => const HoyView()));
              },
            ),
            const Divider(),
            _buildDrawerItem(
              icon: Icons.person_add_alt_1_outlined,
              text: 'Agregar Personas',
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (context) => const AddPersonaScreen()));
              },
            ),
            _buildDrawerItem(
              icon: Icons.calendar_today_outlined,
              text: 'Agregar Citas',
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (context) => const AddCitaScreen()));
              },
            ),
            const Divider(),
            _buildDrawerItem(
              icon: Icons.people_outline,
              text: 'Ver Personas',
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (context) => const ViewPersonasScreen()));
              },
            ),
            _buildDrawerItem(
              icon: Icons.view_list_outlined,
              text: 'Ver Todas las Citas',
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (context) => const ViewCitasScreen()));
              },
            ),
          ],
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.menu_open, size: 60, color: Colors.grey[400]),
              const SizedBox(height: 16),
              Text(
                'Usa el menú para navegar',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, color: Colors.grey[700]),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDrawerItem({required IconData icon, required String text, required GestureTapCallback onTap}) {
    return ListTile(
      leading: Icon(icon, color: Colors.grey[700]),
      title: Text(text, style: const TextStyle(fontSize: 16)),
      onTap: onTap,
    );
  }
}