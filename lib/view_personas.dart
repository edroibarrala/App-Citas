import 'package:flutter/material.dart';
import 'basedatosforanea.dart';
import 'persona.dart';
import 'edit_persona.dart';

class ViewPersonasScreen extends StatefulWidget {
  const ViewPersonasScreen({super.key});

  @override
  _ViewPersonasScreenState createState() => _ViewPersonasScreenState();
}

class _ViewPersonasScreenState extends State<ViewPersonasScreen> {
  late Future<List<Persona>> _personas;

  @override
  void initState() {
    super.initState();
    _recargarPersonas();
  }

  void _recargarPersonas() {
    setState(() {
      _personas = DB.obtenerPersonas();
    });
  }

  void _eliminarPersona(int id) async {
    await DB.eliminarPersona(id);
    ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Persona eliminada (y sus citas también)')));
    _recargarPersonas();
  }

  void _editarPersona(Persona persona) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => EditPersonaScreen(persona: persona)),
    );
    _recargarPersonas();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Personas Agendadas'),
        actions: [IconButton(icon: const Icon(Icons.refresh), onPressed: _recargarPersonas)],
      ),
      body: FutureBuilder<List<Persona>>(
        future: _personas,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No hay personas registradas.'));
          } else {
            return ListView.builder(
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                final persona = snapshot.data![index];
                return Dismissible(
                  key: Key(persona.IDPERSONA.toString()),
                  direction: DismissDirection.startToEnd,
                  background: Container(
                    color: Colors.red,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    alignment: Alignment.centerLeft,
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  onDismissed: (direction) => _eliminarPersona(persona.IDPERSONA!),
                  child: Card(
                    child: ListTile(
                      leading: CircleAvatar(child: Text(persona.NOMBRE[0])),
                      title: Text(persona.NOMBRE),
                      subtitle: Text(persona.TELEFONO),
                      trailing: IconButton(
                        icon: const Icon(Icons.edit, color: Colors.grey),
                        onPressed: () => _editarPersona(persona),
                      ),
                    ),
                  ),
                );
              },
            );
          }
        },
      ),
    );
  }
}