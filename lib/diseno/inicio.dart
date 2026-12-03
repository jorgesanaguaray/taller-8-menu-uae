import 'package:flutter/material.dart'; // Importa los widgets de Material.

class InicioScreen extends StatelessWidget { // Define una pantalla sin estado.
  const InicioScreen({super.key}); // Permite construir la pantalla constante.

  @override // Implementa la construcción de la pantalla de bienvenida.
  Widget build(BuildContext context) { // Recibe el contexto del tema y la ruta.
    return Scaffold( // Proporciona la estructura propia de Inicio.
      appBar: AppBar( // Incluye el título y la flecha automática para regresar.
        title: const Text('Inicio'), // Identifica la opción seleccionada.
      ), // Termina la barra superior.
      body: SafeArea( // Respeta las áreas reservadas del dispositivo.
        child: Center( // Centra el contenido en el espacio disponible.
          child: ConstrainedBox( // Mantiene un ancho cómodo en pantallas grandes.
            constraints: const BoxConstraints( // Define los límites del ancho disponible.
              maxWidth: 520, // Limita el contenido a un ancho cómodo de lectura.
            ), // Limita el ancho.
            child: ListView( // Permite desplazarse con poco espacio o letra grande.
              shrinkWrap: true, // Ajusta la altura al contenido cuando cabe.
              padding: const EdgeInsets.all( // Configura el margen interior de la lista.
                24, // Añade veinticuatro píxeles de espacio interior.
              ), // Separa el contenido del borde.
              children: [ // Organiza el icono y los textos verticalmente.
                Icon( // Representa visualmente la pantalla de Inicio.
                  Icons.home, // Usa el símbolo de una casa.
                  size: 72, // Destaca el icono de bienvenida.
                  color: Theme.of(context).colorScheme.primary, // Usa el tema.
                ), // Termina el icono.
                const SizedBox(height: 24), // Separa el icono del saludo.
                Text( // Presenta el mensaje de bienvenida solicitado.
                  'Pantalla de Inicio', // Saluda al usuario de la aplicación.
                  textAlign: TextAlign.center, // Centra las líneas del saludo.
                  style: Theme.of(context) // Consulta el tema visual de la pantalla.
                      .textTheme // Accede a los estilos de texto compartidos.
                      .headlineSmall, // Da énfasis.
                ), // Termina el saludo.
                const SizedBox( // Añade separación vertical entre elementos.
                  height: 16, // Reserva dieciséis píxeles de altura.
                ), // Separa el saludo de la descripción.
                const Text( // Explica cómo continuar desde la pantalla.
                  'Usa la flecha para volver a la aplicación.', // Orienta.
                  textAlign: TextAlign.center, // Centra el texto descriptivo.
                ), // Termina la descripción.
              ], // Termina la lista de contenido.
            ), // Termina la lista desplazable.
          ), // Termina la restricción de ancho.
        ), // Termina el centrado.
      ), // Termina el área segura.
    ); // Devuelve la estructura de Inicio.
  } // Termina la construcción de la pantalla.
} // Termina InicioScreen.
