import 'package:flutter/material.dart'; // Importa los widgets de Material.

class PerfilScreen extends StatelessWidget { // Define una pantalla sin estado.
  const PerfilScreen({ // Permite crear el perfil con un usuario obligatorio.
    super.key, // Admite una clave para identificar la pantalla.
    required this.usuario, // Recibe el usuario que inició sesión.
  }); // Termina el constructor del perfil.

  final String usuario; // Conserva el nombre recibido mediante navegación.

  @override // Implementa la construcción de la pantalla de perfil.
  Widget build(BuildContext context) { // Recibe el contexto del tema y la ruta.
    return Scaffold( // Proporciona la estructura propia de Perfil.
      appBar: AppBar( // Incluye el título y la flecha automática para regresar.
        title: const Text('Perfil'), // Identifica la opción seleccionada.
      ), // Termina la barra superior.
      body: SafeArea( // Respeta las áreas reservadas del dispositivo.
        child: Center( // Centra el contenido cuando hay espacio disponible.
          child: ConstrainedBox( // Limita el ancho en tabletas y navegadores.
            constraints: const BoxConstraints( // Define los límites del ancho disponible.
              maxWidth: 520, // Limita el contenido a un ancho cómodo de lectura.
            ), // Ancho de lectura.
            child: ListView( // Permite desplazarse con nombres o letras grandes.
              shrinkWrap: true, // Ajusta la altura al contenido cuando cabe.
              padding: const EdgeInsets.all(24), // Añade espacio alrededor.
              children: [ // Organiza el icono y los datos del perfil.
                Icon( // Identifica visualmente los datos del usuario.
                  Icons.account_circle, // Dibuja el símbolo de perfil.
                  size: 88, // Da protagonismo al icono del usuario.
                  color: Theme.of(context).colorScheme.primary, // Usa el tema.
                ), // Termina el icono de perfil.
                const SizedBox(height: 24), // Separa el icono del nombre.
                Text( // Presenta el encabezado de los datos personales.
                  'Datos del usuario', // Describe el contenido de la pantalla.
                  textAlign: TextAlign.center, // Centra el encabezado del perfil.
                  style: Theme.of(context).textTheme.titleLarge, // Destaca el título.
                ), // Finaliza el encabezado de los datos.
                const SizedBox(height: 12), // Separa el título del usuario.
                Text( // Muestra el dato recibido desde el menú de la aplicación.
                  'Usuario: $usuario', // Presenta el usuario que inició sesión.
                  textAlign: // Configura la alineación del nombre del usuario.
                      TextAlign.center, // Centra los nombres de varias líneas.
                  style: Theme.of(context) // Consulta el tema visual de la pantalla.
                      .textTheme // Accede a los estilos de texto compartidos.
                      .headlineSmall, // Destaca el dato.
                ), // Termina el nombre del usuario.
                const SizedBox( // Añade separación vertical entre elementos.
                  height: 16, // Reserva dieciséis píxeles de altura.
                ), // Separa el nombre de la descripción.
                const Text( // Describe el origen del dato mostrado.
                  'Datos recibidos desde el Login.', // Explica el perfil.
                  textAlign: TextAlign.center, // Centra el texto descriptivo.
                ), // Termina la descripción del perfil.
              ], // Termina la lista de contenido.
            ), // Termina la lista desplazable.
          ), // Termina la restricción de ancho.
        ), // Termina el centrado.
      ), // Termina el área segura.
    ); // Devuelve la estructura de Perfil.
  } // Termina la construcción de la pantalla.
} // Termina PerfilScreen.
