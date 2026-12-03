import 'package:flutter/material.dart'; // Importa formularios y navegación.
import '../presentation/screens/acerca_de/acerca_de_screen.dart'; // Conserva Acerca de.
import 'aplicacion.dart'; // Importa la aplicación con el menú lateral.

class LoginScreen extends StatefulWidget { // Permite validar los datos escritos.
  const LoginScreen({super.key}); // Acepta una clave y construcción constante.
  @override // Crea el estado asociado al formulario.
  State<LoginScreen> createState() => _LoginScreenState(); // Instancia su estado.
} // Finaliza la definición pública del login.

class _LoginScreenState extends State<LoginScreen> { // Administra los campos.
  final _formKey = GlobalKey<FormState>(); // Identifica el formulario a validar.
  final usuarioController = TextEditingController(); // Lee el nombre del usuario.
  final _contrasena = TextEditingController(); // Lee la contraseña oculta.

  void _ingresar() { // Atiende el botón y la acción final del teclado.
    if (!_formKey.currentState!.validate()) { // Detiene los datos vacíos.
      return; // Mantiene el formulario abierto para corregir los campos.
    } // Finaliza la validación previa a la navegación.
    FocusScope.of(context).unfocus(); // Cierra el teclado antes de navegar.
    Navigator.push<void>( // Abre la aplicación y conserva el login debajo.
      context, // Usa el navegador de esta pantalla.
      MaterialPageRoute<void>( // Crea la ruta principal de Material.
        builder: (_) => AplicacionScreen( // Construye la aplicación con el dato.
          usuario: usuarioController.text.trim(), // Elimina espacios en los extremos.
        ), // Finaliza la pantalla de la sesión.
      ), // Finaliza la nueva ruta.
    ); // Permite regresar al formulario con Atrás.
  } // Finaliza el inicio de sesión de demostración.

  @override // Libera recursos cuando se retira el login.
  void dispose() { // Atiende el fin del ciclo de vida del formulario.
    usuarioController.dispose(); // Libera el controlador del nombre.
    _contrasena.dispose(); // Libera el controlador de la contraseña.
    super.dispose(); // Completa la limpieza del estado de Flutter.
  } // Finaliza la liberación de recursos.

  @override // Dibuja el formulario de acceso.
  Widget build(BuildContext context) { // Recibe el contexto de navegación.
    return Scaffold( // Proporciona una estructura propia al login.
      appBar: AppBar(title: const Text('LOGIN')), // Presenta el título de clase.
      body: SafeArea( // Evita las áreas reservadas del dispositivo.
        child: Center( // Centra el formulario en el espacio disponible.
          child: SingleChildScrollView( // Admite teclado y texto ampliado.
            padding: const EdgeInsets.all(24), // Separa el contenido del borde.
            child: ConstrainedBox( // Limita el ancho en pantallas grandes.
              constraints: const BoxConstraints(maxWidth: 420), // Ancho máximo.
              child: Form( // Agrupa los campos y ejecuta sus validaciones.
                key: _formKey, // Vincula la clave con este formulario.
                child: Column( // Ordena el contenido verticalmente.
                  mainAxisSize: MainAxisSize.min, // Usa solo la altura necesaria.
                  crossAxisAlignment: CrossAxisAlignment.stretch, // Iguala anchos.
                  children: [ // Comienza el contenido visible del formulario.
                    const Icon(Icons.school_outlined, size: 52), // Identifica UAE.
                    const SizedBox(height: 16), // Separa el icono del título.
                    Text( // Presenta el nombre de la universidad.
                      'Universidad Agraria del Ecuador', // Identidad académica.
                      textAlign: TextAlign.center, // Centra el encabezado.
                      style: Theme.of(context).textTheme.titleLarge, // Destaca el título.
                    ), // Finaliza el encabezado.
                    const SizedBox(height: 8), // Separa los datos del grupo.
                    const Text( // Identifica a los responsables de la entrega.
                      'Grupo 6 · Paralelo 6SB', // Identifica al Grupo 6 en la entrega.
                      textAlign: TextAlign.center, // Centra la identificación.
                    ), // Finaliza los datos del grupo.
                    const SizedBox(height: 28), // Separa el título de los campos.
                    TextFormField( // Recibe y valida el nombre del usuario.
                      key: const ValueKey('usuario'), // Identifica el campo en pruebas.
                      controller: usuarioController, // Conserva el texto ingresado.
                      textInputAction: TextInputAction.next, // Avanza a la contraseña.
                      autocorrect: false, // Evita modificar nombres propios.
                      decoration: const InputDecoration( // Describe el campo.
                        labelText: 'Usuario', // Muestra la etiqueta solicitada.
                        prefixIcon: Icon(Icons.person_outline), // Identifica el usuario.
                      ), // Finaliza la decoración del usuario.
                      validator: (valor) => (valor ?? '').trim().isEmpty // Revisa espacios.
                          ? 'Ingresa tu usuario.' // Explica cómo corregir el campo.
                          : null, // Acepta cualquier nombre no vacío en esta demo.
                    ), // Finaliza el campo de usuario.
                    const SizedBox(height: 16), // Separa los campos del formulario.
                    TextFormField( // Recibe la contraseña sin mostrar sus caracteres.
                      key: const ValueKey('contrasena'), // Identifica el campo en pruebas.
                      controller: _contrasena, // Conserva la entrada del usuario.
                      obscureText: true, // Oculta la contraseña en pantalla.
                      autocorrect: false, // Evita cambios automáticos en la clave.
                      enableSuggestions: false, // Desactiva sugerencias del teclado.
                      textInputAction: TextInputAction.done, // Permite enviar con el teclado.
                      onFieldSubmitted: (_) => _ingresar(), // Aplica la misma validación.
                      decoration: const InputDecoration( // Describe la contraseña.
                        labelText: 'Contraseña', // Presenta la etiqueta del campo.
                        prefixIcon: Icon(Icons.lock_outline), // Identifica el dato oculto.
                      ), // Finaliza la decoración de la contraseña.
                      validator: (valor) => (valor ?? '').trim().isEmpty // Rechaza vacíos.
                          ? 'Ingresa tu contraseña.' // Solicita completar la clave.
                          : null, // Acepta una clave no vacía para la demostración.
                    ), // Finaliza el campo de contraseña.
                    const SizedBox(height: 24), // Separa los campos del botón.
                    FilledButton.icon( // Inicia la sesión de práctica.
                      onPressed: _ingresar, // Valida antes de abrir la aplicación.
                      icon: const Icon(Icons.login), // Representa el acceso.
                      label: const Text('Ingresar'), // Nombra la acción principal.
                    ), // Finaliza el botón de acceso.
                    const SizedBox(height: 8), // Separa las acciones del formulario.
                    TextButton.icon( // Conserva el trabajo de la tarea anterior.
                      onPressed: () { // Abre información sin iniciar sesión.
                        FocusScope.of(context).unfocus(); // Oculta el teclado.
                        Navigator.push<void>( // Permite volver desde Acerca de.
                          context, // Usa el navegador del formulario.
                          MaterialPageRoute<void>( // Define la pantalla informativa.
                            builder: (_) => const AcercaDeScreen(), // Reutiliza la tarea 3.
                          ), // Finaliza la ruta informativa.
                        ); // Solicita la navegación a Acerca de.
                      }, // Finaliza la acción informativa.
                      icon: const Icon(Icons.info_outline), // Identifica información.
                      label: const Text('Acerca de'), // Nombra el destino conservado.
                    ), // Finaliza el botón informativo.
                  ], // Finaliza la lista del formulario.
                ), // Finaliza la columna del formulario.
              ), // Finaliza el formulario validado.
            ), // Finaliza el límite de ancho.
          ), // Finaliza el contenido desplazable.
        ), // Finaliza el centrado del formulario.
      ), // Finaliza el área segura.
    ); // Devuelve el Scaffold de login.
  } // Finaliza la construcción del login.
} // Finaliza el estado del formulario.
