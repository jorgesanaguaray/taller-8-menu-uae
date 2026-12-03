import 'package:flutter/material.dart'; // Importa los widgets de Material.

import '../../widgets/tarjeta_uae.dart'; // Importa la tarjeta de la tarea 3.

class AcercaDeScreen extends StatelessWidget { // Define la pantalla informativa.
  const AcercaDeScreen({super.key}); // Permite crear la pantalla como constante.

  @override // Implementa la construcción del widget sin estado.
  Widget build(BuildContext context) { // Recibe el contexto de la pantalla.
    return Scaffold( // Proporciona una estructura independiente.
      appBar: AppBar( // Crea la barra superior con regreso automático.
        title: const Text('Acerca de'), // Conserva el título de la tarea 3.
      ), // Termina la barra superior.
      body: SafeArea( // Respeta las áreas reservadas del dispositivo.
        child: SingleChildScrollView( // Evita desbordes con letras grandes.
          padding: const EdgeInsets.fromLTRB(24, 48, 24, 32), // Fija los márgenes.
          child: Center( // Centra el contenido horizontalmente.
            child: ConstrainedBox( // Limita el ancho en pantallas grandes.
              constraints: const BoxConstraints(maxWidth: 480), // Fija el límite.
              child: const Column( // Agrupa la tarjeta y el resultado anterior.
                crossAxisAlignment: CrossAxisAlignment.stretch, // Usa el ancho.
                children: [ // Inicia la lista de elementos informativos.
                  TarjetaUae(), // Reutiliza el componente de la tarea 3.
                  SizedBox(height: 24), // Separa la tarjeta de su descripción.
                  Text( // Explica la ubicación del componente reutilizable.
                    'presentation/widgets · reutilizable', // Conserva la etiqueta.
                    textAlign: TextAlign.center, // Centra la descripción.
                    style: TextStyle( // Define la jerarquía de la etiqueta.
                      color: Color(0xFF646B76), // Usa gris legible sobre blanco.
                      fontSize: 13, // Mantiene la descripción discreta.
                    ), // Termina el estilo de la etiqueta.
                  ), // Termina la descripción del componente.
                  SizedBox(height: 32), // Separa el resultado de la tarea 3.
                  Text( // Muestra la salida que pedía la consigna anterior.
                    'Pantalla "Acerca de" -> Tarjeta UAE (widget reutilizable)', // Resultado.
                    textAlign: TextAlign.center, // Centra las líneas del resultado.
                    style: TextStyle( // Destaca la salida de la aplicación.
                      color: Color(0xFF203A5E), // Usa el azul del tema original.
                      fontSize: 16, // Mantiene una lectura cómoda.
                      fontWeight: FontWeight.w600, // Resalta el resultado.
                    ), // Termina el estilo del resultado.
                  ), // Termina el texto del resultado.
                ], // Termina la lista de elementos constantes.
              ), // Termina la columna.
            ), // Termina la restricción de ancho.
          ), // Termina el centrado horizontal.
        ), // Termina el contenido desplazable.
      ), // Termina el área segura.
    ); // Termina la estructura de la pantalla.
  } // Termina la construcción de Acerca de.
} // Termina la clase de la pantalla informativa.
