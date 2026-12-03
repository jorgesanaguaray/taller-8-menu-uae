import 'package:flutter/material.dart'; // Importa los widgets de Material.
import 'diseno/login.dart'; // Importa la pantalla de acceso de la base anterior.

void main() { // Declara el punto de entrada de la aplicación.
  runApp(const MyApp()); // Inicia el árbol de widgets de Flutter.
} // Finaliza la función principal.

class MyApp extends StatelessWidget { // Configura el tema y la primera pantalla.
  const MyApp({super.key}); // Permite construir la aplicación como constante.

  @override // Implementa el método de construcción del widget raíz.
  Widget build(BuildContext context) { // Recibe el contexto de la aplicación.
    return MaterialApp( // Proporciona navegación y estilos compartidos.
      title: 'Taller 8 - Grupo 6', // Identifica el taller y el grupo de trabajo.
      debugShowCheckedModeBanner: false, // Oculta la etiqueta de depuración.
      theme: ThemeData( // Centraliza la apariencia de todas las pantallas.
        colorScheme: ColorScheme.fromSeed( // Crea la paleta de la aplicación.
          seedColor: const Color(0xFF1976D2), // Usa el azul de la referencia.
          primary: const Color(0xFF1976D2), // Comparte el azul en iconos y cabecera.
        ), // Finaliza la paleta de colores.
        scaffoldBackgroundColor: Colors.white, // Mantiene el fondo blanco.
        appBarTheme: const AppBarTheme( // Comparte el estilo de las barras.
          backgroundColor: Color(0xFF1976D2), // Pinta las barras de azul.
          foregroundColor: Colors.white, // Dibuja títulos e iconos blancos.
          centerTitle: false, // Alinea los títulos al inicio de la barra.
        ), // Finaliza la configuración de las barras.
        inputDecorationTheme: const InputDecorationTheme( // Unifica los campos.
          border: OutlineInputBorder(), // Dibuja el borde del formulario.
        ), // Finaliza la decoración de los campos de acceso.
      ), // Finaliza el tema de la aplicación.
      home: const LoginScreen(), // Muestra primero el login con validación.
    ); // Devuelve la aplicación configurada para el taller.
  } // Finaliza la construcción del widget raíz.
} // Finaliza la clase principal.
