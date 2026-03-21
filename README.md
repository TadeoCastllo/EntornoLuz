# Sensor de Luz - Tema Ambiental (entorno_app)

Aplicación móvil desarrollada en Flutter que ajusta su tema (claro/oscuro) de forma automática dependiendo de la iluminación ambiental detectada por el sensor del dispositivo.

## Características

* **Lectura del sensor de luz en tiempo real**: Utiliza el paquete `light` para capturar la cantidad de iluminación (lux) del entorno.
* **Cambio dinámico de tema**: Intercambia entre el modo oscuro y el modo claro automáticamente mediante un controlador de temas (`ThemeController`).
* **Interfaz reactiva**: Muestra en pantalla el valor actual de iluminación (lux) detectado por el sensor, actualizándose al instante.

## Capturas de Pantalla

A continuación se muestran ejemplos del comportamiento de la aplicación adaptándose a la iluminación del entorno:

### Modo Claro
Se activa en entornos con buena iluminación.

![Modo Claro](assets/screenshots/light_mode.jpg)

### Modo Oscuro
Se activa en lugares con poca luz para proteger la vista del usuario y ahorrar energía de la pantalla.

![Modo Oscuro](assets/screenshots/dark_mode.jpg)

## Estructura principal del Proyecto

* `lib/main.dart`: Punto de entrada de la aplicación. Aquí se encuentra la configuración base (`MaterialApp`) y la integración del cambio de tema dictaminado por la luz.
* `lib/ui/home_page.dart`: Vista que contiene la interfaz principal, la cual muestra las instrucciones al usuario y exhibe los valores detectados por el sensor de lux y reacciona a los cambios en el estado.
* `lib/controllers/theme_controller.dart`: Controlador encargado de gestionar la lógica de lectura persistente del sensor de luz y notificar a la interfaz de usuario de cambios en el tema.
* `lib/services/light_service.dart`: Encapsula la lógica relacionada directamente con la conectividad y suscripción al sensor de datos.

## Para comenzar

Si deseas correr este proyecto de principio a fin de forma local:
1. Clona este repositorio o descarga el proyecto.
2. Ejecuta `flutter pub get` en la terminal para obtener las dependencias (como `light`).
3. Conecta un dispositivo físico preferentemente (ya que los emuladores pueden no emular debidamente el sensor de luz o lux) y ejecuta `flutter run`.
