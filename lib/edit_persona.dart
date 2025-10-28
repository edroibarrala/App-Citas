import 'package:flutter/material.dart';
import 'basedatosforanea.dart';
import 'persona.dart';

class EditPersonaScreen extends StatefulWidget {
  final Persona persona;
  const EditPersonaScreen({super.key, required this.persona});

  @override
  _EditPersonaScreenState createState() => _EditPersonaScreenState();
}

class _EditPersonaScreenState extends State<EditPersonaScreen> {
  late TextEditingController _nombreController;
  late TextEditingController _telefonoController;

  @override
  void initState() {
    super.initState();
    _nombreController = TextEditingController(text: widget.persona.NOMBRE);
    _telefonoController = TextEditingController(text: widget.persona.TELEFONO);
  }

  void _actualizarPersona() async {
    if (_nombreController.text.isNotEmpty && _telefonoController.text.isNotEmpty) {
      Persona personaActualizada = Persona(
        IDPERSONA: widget.persona.IDPERSONA,
        NOMBRE: _nombreController.text,
        TELEFONO: _telefonoController.text,
      );
      await DB.actualizarPersona(personaActualizada);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Persona actualizada correctamente')),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Editar Persona'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: <Widget>[
            TextField(
              controller: _nombreController,
              decoration: const InputDecoration(labelText: 'Nombre'),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _telefonoController,
              decoration: const InputDecoration(labelText: 'Teléfono'),
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _actualizarPersona,
              child: const Text('Actualizar Persona'),
            ),
          ],
        ),
      ),
    );
  }
}