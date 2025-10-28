import 'package:flutter/material.dart';
import 'basedatosforanea.dart';
import 'cita.dart';

class HoyView extends StatefulWidget {
  const HoyView({super.key});

  @override
  State<HoyView> createState() => _HoyViewState();
}

class _HoyViewState extends State<HoyView> {
  late Future<List<Cita>> _citasFuturas;

  @override
  void initState() {
    super.initState();
    _citasFuturas = DB.obtenerCitasHoyAdelante();
  }

  void _recargarCitas() {
    setState(() {
      _citasFuturas = DB.obtenerCitasHoyAdelante();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Próximas Citas'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _recargarCitas,
          ),
        ],
      ),
      body: FutureBuilder<List<Cita>>(
        future: _citasFuturas,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(
              child: Text(
                'No tienes citas próximas.',
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            );
          } else {
            final citas = snapshot.data!;
            return ListView.builder(
              padding: const EdgeInsets.all(8),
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