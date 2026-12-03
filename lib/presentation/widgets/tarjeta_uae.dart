import 'package:flutter/material.dart'; // Importa los componentes de Material.

class TarjetaUae extends StatelessWidget { // Define una tarjeta sin estado mutable.
  const TarjetaUae({ // Permite construir tarjetas constantes y personalizables.
    super.key, // Recibe la clave de la instancia en el árbol de widgets.
    this.titulo = 'Tarjeta UAE', // Conserva el título de la tarea anterior.
    this.descripcion = 'Universidad Agraria\ndel Ecuador', // Conserva el texto.
  }); // Termina el constructor del componente reutilizable.

  final String titulo; // Almacena el título recibido por el constructor.
  final String descripcion; // Almacena la descripción personalizable.

  @override // Implementa la construcción del componente.
  Widget build(BuildContext context) { // Recibe el contexto del árbol de widgets.
    return Container( // Dibuja el fondo y el contorno de la tarjeta.
      padding: const EdgeInsets.all(24), // Separa el contenido de los bordes.
      decoration: BoxDecoration( // Define los colores y la forma exterior.
        color: const Color(0xFFEAF5EF), // Aplica el fondo verde claro original.
        border: Border.all( // Delimita el componente con un contorno visible.
          color: const Color(0xFF2F8943), // Usa el verde de la tarea anterior.
          width: 2, // Define un borde de dos píxeles lógicos.
        ), // Termina la configuración del borde.
        borderRadius: BorderRadius.circular(16), // Redondea las esquinas.
      ), // Termina la decoración exterior.
      child: Column( // Ordena el emblema, el título y la descripción.
        mainAxisSize: MainAxisSize.min, // Ajusta la altura al contenido.
        children: [ // Inicia los elementos interiores de la tarjeta.
          const CircleAvatar( // Presenta el emblema textual de la universidad.
            radius: 26, // Conserva el tamaño del emblema circular.
            backgroundColor: Color(0xFF2F8943), // Pinta el círculo de verde.
            foregroundColor: Colors.white, // Muestra las siglas en blanco.
            child: FittedBox( // Ajusta las siglas cuando aumenta el texto.
              child: Padding( // Mantiene espacio alrededor del emblema.
                padding: EdgeInsets.all(4), // Separa las letras del círculo.
                child: Text( // Representa las siglas de la universidad.
                  'UAE', // Identifica a la Universidad Agraria del Ecuador.
                  style: TextStyle( // Define el aspecto de las siglas.
                    fontWeight: FontWeight.bold, // Resalta el emblema en negrita.
                  ), // Termina el estilo de las siglas.
                ), // Termina el texto del emblema.
              ), // Termina el margen interior del emblema.
            ), // Termina el ajuste de las siglas al círculo.
          ), // Termina el emblema circular.
          const SizedBox(height: 16), // Separa el emblema del título.
          Text( // Presenta el título configurable del componente.
            titulo, // Utiliza el valor recibido por el constructor.
            textAlign: TextAlign.center, // Centra el título en la tarjeta.
            style: const TextStyle( // Conserva la jerarquía visual del título.
              color: Color(0xFF2F8943), // Usa el verde del contorno.
              fontSize: 20, // Destaca el nombre de la tarjeta.
              fontWeight: FontWeight.bold, // Resalta el título en negrita.
            ), // Termina el estilo del título.
          ), // Termina el texto del título.
          const SizedBox(height: 8), // Separa el título de la descripción.
          Text( // Presenta la descripción configurable del componente.
            descripcion, // Utiliza el contenido recibido por el constructor.
            textAlign: TextAlign.center, // Centra las líneas de la descripción.
            style: const TextStyle( // Define la apariencia de la descripción.
              color: Color(0xFF213247), // Asegura contraste sobre verde claro.
              fontSize: 15, // Mantiene una lectura cómoda.
              height: 1.4, // Separa las líneas de texto.
            ), // Termina el estilo de la descripción.
          ), // Termina el texto de la descripción.
        ], // Termina la lista de elementos interiores.
      ), // Termina la columna de la tarjeta.
    ); // Termina el contenedor del componente.
  } // Termina la construcción de la tarjeta.
} // Termina la clase del widget reutilizable.
