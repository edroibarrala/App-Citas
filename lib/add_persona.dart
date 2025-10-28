import 'package:flutter/material.dart';
import 'basedatosforanea.dart';
import 'persona.dart';

class AddPersonaScreen extends StatefulWidget {
  const AddPersonaScreen({super.key});

  @override
  _AddPersonaScreenState createState() => _AddPersonaScreenState();
}

class _AddPersonaScreenState extends State<AddPersonaScreen> {
  final TextEditingController _nombreController = TextEditingController();
  final TextEditingController _telefonoController = TextEditingController();

  void _addPersona() async {
    if (_nombreController.text.isNotEmpty && _telefonoController.text.isNotEmpty) {
      Persona newPersona = Persona(
        NOMBRE: _nombreController.text,
        TELEFONO: _telefonoController.text,
      );
      await DB.insertarPersona(newPersona);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Persona agregada exitosamente ✅')),
      );
      _nombreController.clear();
      _telefonoController.clear();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Por favor, llena todos los campos')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Agregar Persona'),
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
              onPressed: _addPersona,
              child: const Text('Guardar Persona'),
            ),
          ],
        ),
      ),
    );
  }
}