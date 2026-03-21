// Importa el paquete externo específico llamado 'light', el cual permite leer los datos del sensor de luz ambiente del sistema.
import 'package:light/light.dart';

// Clase encargada exclusivamente de manejar la lógica de inicialización y comunicación con el hardware del sensor.
class LightService {
  // Se crea e inicializa un objeto inmutable o instancia privada de la clase Light proveniente de la librería previamente importada.
  final Light _light = Light();

  // Propiedad en forma de getter público que retorna un Steam (flujo continuo de datos a futuro) de números enteros (los lux).
  Stream <int> get lightStream {
    // Retorna el stream real nativo del objeto _light, al que otras clases se pueden suscribir (listen) para recibir la info de luz.
    return _light.lightSensorStream;
  }
}