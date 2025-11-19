import 'package:app_campeonatos_fifa/servicios/campeonato_servicio.dart';
import 'package:app_campeonatos_fifa/servicios/grupo_servicio.dart';
import 'package:flutter/material.dart';

class GruposVista extends StatefulWidget {
  const GruposVista({super.key});

  @override
  State<GruposVista> createState() => _GruposVistaState();
}

class _GruposVistaState extends State<GruposVista> {
  List<dynamic> campeonatos = [];
  List<dynamic> grupos = [];

  dynamic campeonatoSeleccionado;

  @override
  void initState() {
    super.initState();
    _cargarCampeonatos();
  }

  Future<void> _cargarCampeonatos() async {
    final servicio = CampeonatoServicio();
    final data = await servicio.obtenerCampeonatos();

    setState(() {
      campeonatos = data;
    });
  }

  Future<void> _cargarGrupos(int idCampeonato) async {
    final servicioGrupos = GrupoServicio();
    final data = await servicioGrupos.obtenerGrupos(idCampeonato);

    setState(() {
      grupos = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Grupos Campeonatos Mundiales")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // ====== Lista o dropdown de Campeonatos ======
            if (campeonatos.isEmpty)
              const CircularProgressIndicator()
            else
              DropdownButtonFormField<dynamic>(
                value: campeonatoSeleccionado,
                hint: const Text("Seleccione un campeonato"),
                items: campeonatos.map((c) {
                  return DropdownMenuItem(
                    value: c,
                    child: Text(c["nombre"] ?? "Sin nombre"),
                  );
                }).toList(),
                onChanged: (itemSeleccionado) {
                  setState(() {
                    campeonatoSeleccionado = itemSeleccionado;
                    grupos = [];
                  });
                  _cargarGrupos(itemSeleccionado["id"]);
                },
              ),

            const SizedBox(height: 20),

            // ====== Lista de Grupos ======
            Expanded(
              child: grupos.isEmpty
                  ? const Center(child: Text("Seleccione un grupo"))
                  : ListView.builder(
                      itemCount: grupos.length,
                      itemBuilder: (context, index) {
                        final g = grupos[index];
                        return ListTile(
                          title: Text(g["nombre"] ?? "Grupo sin nombre"),
                          subtitle: Text("ID: ${g["id"]}"),
                          onTap: () {
                            // Aquí puedes navegar a la tabla de posiciones
                            Navigator.pushNamed(
                              context,
                              "/posiciones",
                              arguments: g["id"],
                            );
                          },
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
