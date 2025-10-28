import 'package:flutter/material.dart';
import 'basedatosforanea.dart';
import 'cita.dart';

class ViewCitasScreen extends StatefulWidget {
  const ViewCitasScreen({super.key});

  @override
  _ViewCitasScreenState createState() => _ViewCitasScreenState();
}

class _ViewCitasScreenState extends State<ViewCitasScreen> {
  late Future<List<Cita>> _citas;

  @override
  void initState() {
    super.initState();
    _refreshCitas();
  }

  void _refreshCitas() {
    setState(() {
      _citas = DB.obtenerCitas();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Citas Agendadas'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Actualizar lista',
            onPressed: _refreshCitas,
          ),
        ],
      ),
      body: FutureBuilder<List<Cita>>(
        future: _citas,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(
              child: Text(
                'No hay citas registradas.',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            );
          } else {
            final citas = snapshot.data!;
            return ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: citas.length,
              itemBuilder: (context, index) {
                final cita = citas[index];
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          cita.LUGAR,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Icon(Icons.calendar_today, size: 16, color: Colors.grey[600]),
                            const SizedBox(width: 8),
                            Text(
                              '${cita.FECHA} - ${cita.HORA}',
                              style: TextStyle(fontSize: 15, color: Colors.grey[800]),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        if (cita.ANOTACIONES.isNotEmpty) ...[
                          const Divider(),
                          const SizedBox(height: 8),
                          Text(
                            cita.ANOTACIONES,
                            style: TextStyle(fontSize: 14, color: Colors.grey[700]),
                          ),
                        ]
                      ],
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