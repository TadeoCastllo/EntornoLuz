// Importa el paquete de Material Design que contiene los widgets y herramientas principales para la UI de Flutter.
import 'package:flutter/material.dart';
// Importa el controlador del tema, encargado de gestionar los cambios entre tema claro y oscuro según la luz.
import 'controllers/theme_controller.dart';
// Importa la página principal de la aplicación, donde se mostrará la interfaz al usuario.
import 'ui/home_page.dart';

// Función principal de la aplicación, el punto de entrada donde inicia la ejecución del código.
void main() {
  // Llama a runApp para iniciar la aplicación e inflar el widget raíz, que en este caso es MyApp.
  runApp(MyApp());
}

// Clase principal de la aplicación, hereda de StatefulWidget porque necesita manejar el estado cambiante del tema.
class MyApp extends StatefulWidget {
  // Sobrescribe el método createState para devolver la clase de estado asociada a este widget.
  @override
  State<MyApp> createState() => _MyAppState();
}

// Clase de estado para MyApp, gestiona la lógica de la interfaz y la reactividad cuando varía la iluminación.
class _MyAppState extends State<MyApp> {
  // Crea e inicializa una instancia final del controlador de temas, que escucha y provee los datos del sensor.
  final ThemeController controller = ThemeController();

  // Método de inicialización del estado, se ejecuta una sola vez al instanciar este widget inflado.
  @override
  void initState() {
    // Llama al método initState de la clase padre (State) para completar correctamente el ciclo de vida.
    super.initState();
    // Inicia la escucha activa del sensor de luz a través del método startListening del controlador.
    controller.startListening();
  }

  // Método build, se encarga de construir y retornar el árbol de widgets que representa la UI en pantalla.
  @override
  Widget build(BuildContext context) {
    // Retorna un AnimatedBuilder, que redibuja su contenido automáticamente cuando el controlador emite una notificación.
    return AnimatedBuilder(
      // Se suscribe a los cambios del controller (que es ChangeNotifier) mediante la propiedad animation.
      animation: controller,
      // La función builder indica qué se debe construir cada vez que haya una actualización del controlador.
      builder: (context, _) {
        // Devuelve el widget MaterialApp, que es la raíz de una app de Material Design conteniendo temas, rutas, etc.
        return MaterialApp(
          // Oculta la etiqueta o banner de "DEBUG" que aparece en la esquina superior derecha por defecto.
          debugShowCheckedModeBanner: false,
          // Define el título de la aplicación, utilizado internamente por el OS en la lista de apps.
          title: 'Ambient Light Theme',

          // Configura la paleta de colores a utilizar para el tema claro (por defecto en Flutter).
          theme: ThemeData.light(),
          // Configura la paleta de colores a utilizar cuando el modo de tema sea oscuro.
          darkTheme: ThemeData.dark(),

          // Especifica qué modo usar (ThemeMode.light o ThemeMode.dark) basándose en la variable del controlador.
          themeMode: controller.themeMode,

          // Código original comentado: home: HomePage(),
          // Define la página que se mostrará inicialmente, pasándole parámetro de los lux actuales obtenidos por el controlador.
          home: HomePage(lux: controller.lux),
        );
      },
    );
  }
}
