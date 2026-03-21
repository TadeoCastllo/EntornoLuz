// Importa el paquete de Material Design para poder utilizar enumeraciones como ThemeMode y clases como ChangeNotifier.
import 'package:flutter/material.dart';
// Importa el servicio que sirve para encapsular el acceso de hardware al sensor de luz.
import '../services/light_service.dart';

// Definición general de la clase, que hereda de ChangeNotifier para poder alertar a la UI cuando cambie el tema y redibujar.
class ThemeController extends ChangeNotifier {
  // Variable final y privada donde se instancia la clase LightService para tener acceso a su Stream.
  final LightService _lightService = LightService();

  // Variable privada que almacena el tema actual; por defecto la app inicia siendo clara.
  ThemeMode _themeMode = ThemeMode.light;
  // Getter público para poder leer la variable _themeMode desde los widgets de la app sin modificarla directamente.
  ThemeMode get themeMode => _themeMode;

  // Variable privada que puede ser nula (por eso el signo '?'), usada para almacenar el nivel de luz en "lux" recibidos.
  int? _lux;
  // Getter público para exponer el nivel de luz (_lux) para graficarlo en la vista de forma segura frente a modificaciones.
  int? get lux => _lux;

  // Método público que se encarga de iniciar la subscripción a los eventos generados por el sensor de luz en el teléfono.
  void startListening() {
    // Al flujo de datos de lightStream del servicio se le agrega un listener para capturar cualquier elemento nuevo (valor en lux).
    _lightService.lightStream.listen((luxValue) {
      // Se actualiza la variable privada _lux con el último valor reportado por el sensor del teléfono.
      _lux = luxValue;

      // Condición que evalúa si el nivel de luz exterior es inferior a 50 (considerado un ambiente con poca luz).
      if (luxValue < 50) {
        // En caso de que se determine que la luz en el ambiente es baja, el modo de tema cambia a oscuro.
        _themeMode = ThemeMode.dark;
      // Rama contraria: se ejecuta cuando luxValue sea de 50 hacia arriba (ambientes razonablemente iluminados).
      } else {
        // Debido a la luz suficiente en el entorno, se ajusta el modo de tema general a claro.
        _themeMode = ThemeMode.light;
      }

      // Función heredada de ChangeNotifier que avisa a los listeners (AnimatedBuilder) para que reconstruyan los widgets.
      notifyListeners();
    });
  }
}
