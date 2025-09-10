import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../view_models/pelicula_view_model.dart';
import '../models/pelicula.dart';

class PantallaListaPeliculas extends StatelessWidget {
  const PantallaListaPeliculas({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Gestion de Peliculas")),
      body: Column(
        children: [
          Expanded(
            child: Consumer<PeliculaViewModel>(
              builder: (context, viewModel, child) {
                return ListView.builder(
                  itemCount: viewModel.peliculas.length,
                  itemBuilder: (context, index) {
                    final pelicula = viewModel[index];
                    return ListTile(
                      title: Text(pelicula.titulo),

                      subtitle: Column(Text(pelicula.descripcion)),
                    );
                  },
                );
              },
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Provider.of<PeliculaViewModel>(
                context,
                listen: false,
              ).agregarPelicula(
                Pelicula(
                  titulo: "Nueva Pelicula",
                  descripcion: "Una nueva pelicula añadida.",
                  fechaEstreno: "2023-03-01",
                  director: "Colque Dereck",
                  duracion: "50 minutos",
                ),
              );
            },
            child: Text("Agregar Pelicula"),
          ),
        ],
      ),
    );
  }
}
