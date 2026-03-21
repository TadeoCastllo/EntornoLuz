// Importa el paquete flutter/material, que incluye utilidades de interfaz y widgets fundamentales para Flutter.
import 'package:flutter/material.dart';

// Clase que representa la vista principal, es un StatelessWidget indicando que no cuenta con un estado propio variable, se nutre de datos externos.
class HomePage extends StatelessWidget {
  // Define un dato final (no puede reasignarse internamente) y nulable (int?), donde residirá la cantidad de lux actual a mostrar.
  final int? lux;

  // Constructor que recibe 'key' de forma super y marca el parámetro 'lux' como estrictamente obligatorio o requerido.
  const HomePage({super.key, required this.lux});

  // Sobrescribe la función 'build', llamada por Flutter para dibujar la jerarquía visual de este componente o widget.
  @override
  Widget build(BuildContext context) {
    // Retorna un widget Scaffold que implementa la estructura visual principal del padrón de Material Design.
    return Scaffold(
      // Se crea y asigna una barra de navegación superior (AppBar) para colocar el título de la actividad.
      appBar: AppBar(
        // Añade al appbar un Widget de texto constante informando el nombre a simple vista.
        title: const Text("Sensor de luz")
      ),
      // Construye el cuerpo central del andamio de la vista, limitándolo con el widget Center para centrado de su hijo directro.
      body: Center(
        // Su hijo será un Column, el cual sirve para alinear diversos widgets uno tras otro en posición vertical de arriba a abajo.
        child: Column(
          // Centra todos los elementos provistos en el arreglo anterior respecto al largo del eje principal que es la vertical.
          mainAxisAlignment: MainAxisAlignment.center,
          // La propiedad children es una matriz de widgets, englobando a todos los elementos contenidos en esta columna.
          children: [
            // El primer hijo es un objeto widget de texto predefinido que no alterará su estado estático.
            const Text(
              // Contenido final en texto a representar en pantalla dando instrucciones de la utilidad de la app.
              "El tema cambia automáticamente según la luz del entorno",
              // Asegura que las palabras contenidas se encuentren centradas si la cadena usa más de un renglón del ancho del móvil.
              textAlign: TextAlign.center,
            ),

            // Otorga y marca un bloque transparente o separación vertical de 20 píxeles entre los elementos utilizando una caja configurada.
            const SizedBox(height: 20),

            // Crea un último texto visible que variará dependiendo del valor captado por el sensor por lo cual no ocupa prefijo 'const'.
            Text(
              // Si la variable lux existe incrusta el número real en la string, si no está lista (null), se coloca texto de carga.
              "Lux detectado: ${lux ?? "Leyendo sensor..."}",
              // Aplica personalizaciones visuales básicas al texto configurando la variable de estilo tipográfico local.
              style: const TextStyle(
                // Establece el uso de una fuente mayor de tamaño 20 píxeles, logrando una correcta prominencia visual de datos.
                fontSize: 20, 
                // Convierte visualmente los trazados numéricos en trazos gruesos "bold" o en negritas remarcadas para resaltar.
                fontWeight: FontWeight.bold
              ),
            ),
          ],
        ),
      ),
    );
  }
}
