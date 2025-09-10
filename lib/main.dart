import 'package:flutter/material.dart';
import 'package:provider/provider.dar';
import 'views/pelicula_list_screen.dart';
import 'view_models/pelicula_view_model.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => PeliculaViewModel(),
      child: MaterialApp(
        title: 'Gestion de Peliculas',
        theme: ThemeData(primarySwatch: Colors.blue),
        home: PantallaListaPeliculas(),
      ),
    );
  }
}
