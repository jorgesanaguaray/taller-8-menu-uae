import 'package:flutter/material.dart'; // Importa los widgets y el navegador.
import 'inicio.dart'; // Importa el primer destino del menú lateral.
import 'perfil.dart'; // Importa el destino que recibe el usuario del login.

class AplicacionScreen extends StatelessWidget { // Define la pantalla principal.
  const AplicacionScreen({super.key, required this.usuario}); // Recibe el usuario.
  final String usuario; // Conserva el nombre enviado desde el formulario.

  @override // Implementa la construcción de la pantalla principal.
  Widget build(BuildContext context) { // Recibe el contexto de la ruta actual.
    return Scaffold( // Organiza la barra, el Drawer y el saludo.
      appBar: AppBar(title: const Text('Aplicación')), // Incluye el botón del menú.
      drawer: Drawer( // Declara las cuatro opciones de la base de Semana 7.
        child: SafeArea( // Evita las áreas reservadas del dispositivo.
          child: ListView( // Permite desplazar el menú si el texto crece.
            padding: EdgeInsets.zero, // Alinea la cabecera con el borde del menú.
            children: [ // Inicia la cabecera y las opciones del Drawer.
              Container( // Dibuja la cabecera sin imponer una altura fija.
                color: Theme.of(context).colorScheme.primary, // Usa el azul común.
                padding: const EdgeInsets.all(24), // Separa la identidad del borde.
                child: Column( // Coloca el icono y el nombre uno debajo del otro.
                  crossAxisAlignment: CrossAxisAlignment.start, // Alinea al inicio.
                  children: [ // Inicia los datos visibles de la sesión.
                    const Icon(Icons.account_circle, size: 48, color: Colors.white), // Identifica al usuario.
                    const SizedBox(height: 12), // Separa el icono del nombre.
                    Text( // Muestra el nombre recibido desde el login.
                      usuario, // Utiliza el mismo dato que se enviará a Perfil.
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(color: Colors.white), // Destaca el nombre sobre azul.
                    ), // Finaliza el nombre de la cabecera.
                  ], // Finaliza los datos de la sesión.
                ), // Finaliza la columna de la cabecera.
              ), // Finaliza la cabecera del Drawer.
              ListTile( // Define la primera opción del menú lateral.
                leading: const Icon(Icons.home), // Identifica la opción Inicio.
                title: const Text('Inicio'), // Muestra el nombre del destino.
                onTap: () { // Responde al toque sobre Inicio.
                  Navigator.pop(context); // Cierra primero el Drawer abierto.
                  Navigator.push<void>( // Añade Inicio al historial de rutas.
                    context, // Usa el navegador de la pantalla principal.
                    MaterialPageRoute<void>( // Crea una transición Material.
                      builder: (_) => const InicioScreen(), // Construye Inicio.
                    ), // Finaliza la ruta de Inicio.
                  ); // Abre Inicio y permite regresar con la flecha superior.
                }, // Finaliza la acción de la primera opción.
              ), // Finaliza la opción Inicio.
              ListTile( // Define la segunda opción del menú lateral.
                leading: const Icon(Icons.person_outline), // Identifica el perfil.
                title: const Text('Perfil'), // Muestra el nombre del destino.
                onTap: () { // Responde al toque sobre Perfil.
                  Navigator.pop(context); // Cierra el menú antes de navegar.
                  Navigator.push<void>( // Conserva Aplicación debajo del perfil.
                    context, // Usa el navegador de la pantalla principal.
                    MaterialPageRoute<void>( // Crea la ruta de la segunda opción.
                      builder: (_) => PerfilScreen(usuario: usuario), // Envía el usuario al constructor de Perfil.
                    ), // Finaliza la ruta que transporta el nombre.
                  ); // Abre Perfil con los datos de la sesión actual.
                }, // Finaliza la acción de la segunda opción.
              ), // Finaliza la opción Perfil.
              const Divider(height: 1), // Separa las opciones pendientes del taller.
              const ListTile( // Conserva Configuración sin programar en Semana 8.
                leading: Icon(Icons.settings_outlined), // Representa los ajustes.
                title: Text('Configuración'), // Conserva la tercera etiqueta.
              ), // Omite onTap porque la consigna deja esta opción pendiente.
              const ListTile( // Conserva Cerrar sesión sin programar en Semana 8.
                leading: Icon(Icons.logout), // Representa la salida de la sesión.
                title: Text('Cerrar sesión'), // Conserva la cuarta etiqueta.
              ), // Omite onTap conforme al alcance del Taller 8.
            ], // Finaliza las opciones del Drawer.
          ), // Finaliza la lista desplazable del menú.
        ), // Finaliza el área segura del Drawer.
      ), // Finaliza el menú lateral.
      body: SafeArea( // Respeta las áreas reservadas de la pantalla.
        child: Center( // Centra el saludo en el espacio disponible.
          child: ListView( // Admite nombres largos y tamaños de letra grandes.
            shrinkWrap: true, // Ocupa solo la altura necesaria cuando cabe.
            padding: const EdgeInsets.all(24), // Separa el contenido de los bordes.
            children: [ // Inicia el contenido de bienvenida.
              Icon(Icons.school, size: 72, color: Theme.of(context).colorScheme.primary), // Identifica el entorno académico.
              const SizedBox(height: 24), // Separa el icono del saludo.
              Text( // Presenta el saludo personalizado de la consigna.
                'Bienvenido, $usuario', // Interpola el nombre recibido del login.
                textAlign: TextAlign.center, // Centra el saludo y sus saltos de línea.
                style: Theme.of(context).textTheme.headlineSmall, // Destaca el saludo.
              ), // Finaliza el saludo personalizado.
              const SizedBox(height: 12), // Separa el saludo de la indicación.
              const Text( // Explica cómo abrir las dos pantallas disponibles.
                'Abre el menú para visitar Inicio y Perfil.', // Orienta la navegación.
                textAlign: TextAlign.center, // Centra la indicación del menú.
              ), // Finaliza la indicación de navegación.
            ], // Finaliza el contenido de bienvenida.
          ), // Finaliza la lista adaptable del contenido.
        ), // Finaliza el centrado de la bienvenida.
      ), // Finaliza el área segura de Aplicación.
    ); // Devuelve la pantalla principal con su menú.
  } // Finaliza la construcción de Aplicación.
} // Finaliza la clase que recibe el usuario del login.
