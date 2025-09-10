import 'package:flutter/foundation.dart';
import '../models/pelicula.dart';

class PeliculaViewModel extends ChangeNotifier {
  List<Pelicula> _peliculas = [];
  PeliculaViewModel() {
    cargarPeliculas();
  }

  List<Pelicula> get peliculas => _peliculas;

  void agregarPelicula(Pelicula pelicula) {
    _peliculas.add(pelicula);
    notifyListeners();
  }

  void cargarPeliculas() {
    _peliculas = [
      Pelicula(
        titulo: "origen",
        descripcion: "Un thriller que desafia la mente.",
        fechaEstreno: "2010-07-16",
        director: "Rodriguez",
        duracion: "120 minutos",
      ),
      Pelicula(
        titulo: "Titanic",
        descripcion: "Una historia de amor a bordo del barco condenado.",
        fechaEstreno: "1997-12-19",
        director: "Aguilar",
        duracion: "60 minutos",
      ),
    ];
    notifyListeners();
  }
}
