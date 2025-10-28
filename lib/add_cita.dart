import 'package:flutter/material.dart';
import 'basedatosforanea.dart';
import 'cita.dart';
import 'persona.dart';

class AddCitaScreen extends StatefulWidget {
  const AddCitaScreen({super.key});

  @override
  _AddCitaScreenState createState() => _AddCitaScreenState();
}

class _AddCitaScreenState extends State<AddCitaScreen> {
  final TextEditingController _lugarController = TextEditingController();
  final TextEditingController _fechaController = TextEditingController();
  final TextEditingController _horaController = TextEditingController();
  final TextEditingController _anotacionesController = TextEditingController();

  List<Persona> _personas = [];
  Persona? _selectedPersona;

  @override
  void initState() {
    super.initState();
    _loadPersonas();
  }

  void _loadPersonas() async {
    List<Persona> personas = await DB.obtenerPersonas();
    setState(() {
      _personas = personas;
    });
  }

  void _addCita() async {
    if (_lugarController.text.isNotEmpty &&
        _fechaController.text.isNotEmpty &&
        _horaController.text.isNotEmpty &&
        _selectedPersona != null) {
      Cita newCita = Cita(
        LUGAR: _lugarController.text,
        FECHA: _fechaController.text,
        HORA: _horaController.text,
        ANOTACIONES: _anotacionesController.text,
        IDPERSONA: _selectedPersona!.IDPERSONA!,
      );
      // CORRECCIÓN: Debes insertar en la tabla CITA, no PERSONA.
      await DB.insertarCita(newCita);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Cita agregada exitosamente ✅')),
      );
      _lugarController.clear();
      _fechaController.clear();
      _horaController.clear();
      _anotacionesController.clear();
      setState(() {
        _selectedPersona = null;
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Por favor, llena todos los campos y selecciona una persona')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Agregar Cita'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              DropdownButtonFormField<Persona>(
                decoration: const InputDecoration(
                  labelText: 'Selecciona una persona',
                  border: OutlineInputBorder(),
                ),
                isExpanded: true,
                value: _selectedPersona,
                onChanged: (Persona? newValue) {
                  setState(() {
                    _selectedPersona = newValue;
                  });
                },
                items: _personas.map<DropdownMenuItem<Persona>>((Persona persona) {
                  return DropdownMenuItem<Persona>(
                    value: persona,
                    child: Text(persona.NOMBRE),
                  );
                }).toList(),
                validator: (value) => value == null ? 'Campo requerido' : null,
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _lugarController,
                decoration: const InputDecoration(labelText: 'Lugar'),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _fechaController,
                decoration: const InputDecoration(labelText: 'Fecha (YYYY-MM-DD)'),
                keyboardType: TextInputType.datetime,
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _horaController,
                decoration: const InputDecoration(labelText: 'Hora (HH:MM)'),
                keyboardType: TextInputType.datetime,
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _anotacionesController,
                decoration: const InputDecoration(labelText: 'Anotaciones'),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _addCita,
                child: const Text('Guardar Cita'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}