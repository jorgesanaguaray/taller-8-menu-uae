import 'package:flutter/material.dart'; // Permite localizar campos, iconos y rutas.
import 'package:flutter_test/flutter_test.dart'; // Proporciona las pruebas de widgets.
import 'package:taller_8_menu_uae/main.dart'; // Inicia la misma aplicación del taller.
import 'package:taller_8_menu_uae/diseno/aplicacion.dart'; // Identifica la pantalla del Drawer.
import 'package:taller_8_menu_uae/diseno/inicio.dart'; // Identifica la pantalla Inicio.
import 'package:taller_8_menu_uae/diseno/login.dart'; // Identifica el formulario de acceso.
import 'package:taller_8_menu_uae/diseno/perfil.dart'; // Identifica el destino del usuario.
import 'package:taller_8_menu_uae/presentation/screens/acerca_de/acerca_de_screen.dart'; // Verifica la pantalla heredada.
import 'package:taller_8_menu_uae/presentation/widgets/tarjeta_uae.dart'; // Verifica el componente heredado.

const _usuario = ValueKey('usuario'); // Identifica el campo del nombre de usuario.
const _contrasena = ValueKey('contrasena'); // Identifica el campo de contraseña.

ScaffoldState _estructura(WidgetTester tester) { // Localiza el Scaffold de la aplicación.
  final pantalla = find.byType(AplicacionScreen); // Evita confundirlo con el login conservado.
  final scaffold = find.descendant(of: pantalla, matching: find.byType(Scaffold)).first; // Busca la estructura del menú.
  return tester.state<ScaffoldState>(scaffold); // Devuelve el estado para revisar el Drawer.
} // Termina la búsqueda del Scaffold principal.

Future<void> _ingresar(WidgetTester tester, {String usuario = 'estudiante'}) async { // Comparte un ingreso válido.
  await tester.enterText(find.byKey(_usuario), usuario); // Escribe el nombre solicitado por cada caso.
  await tester.enterText(find.byKey(_contrasena), 'clave123'); // Completa la contraseña de demostración.
  tester.testTextInput.hide(); // Oculta el teclado antes de pulsar el botón.
  await tester.ensureVisible(find.text('Ingresar')); // Hace accesible el botón en pantallas pequeñas.
  await tester.tap(find.text('Ingresar')); // Envía los datos a la validación del login.
  await tester.pumpAndSettle(); // Espera la navegación hacia la aplicación.
} // Termina la ayuda de ingreso.

Future<void> _abrirMenu(WidgetTester tester) async { // Comparte la apertura del menú principal.
  _estructura(tester).openDrawer(); // Abre el mismo Drawer del botón superior.
  await tester.pumpAndSettle(); // Espera la animación completa del menú.
} // Termina la ayuda de apertura.

Future<void> _seleccionarOpcion(WidgetTester tester, String opcion) async { // Selecciona una opción del Drawer.
  final destino = find.descendant(of: find.byType(Drawer), matching: find.text(opcion)); // Busca la etiqueta dentro del menú.
  final lista = find.descendant(of: find.byType(Drawer), matching: find.byType(Scrollable)).first; // Localiza la lista desplazable.
  await tester.scrollUntilVisible(destino, 160, scrollable: lista); // Admite opciones fuera del alto disponible.
  await tester.pumpAndSettle(); // Espera la posición final antes de pulsar la opción.
  await tester.tap(destino); // Pulsa la opción como lo haría el usuario.
  await tester.pumpAndSettle(); // Espera cualquier cierre del menú o cambio de pantalla.
} // Termina la ayuda de selección.

Future<void> _abrirOpcion(WidgetTester tester, String opcion) async { // Reúne la apertura y selección del menú.
  await _abrirMenu(tester); // Abre el menú de la aplicación activa.
  await _seleccionarOpcion(tester, opcion); // Ejecuta la opción solicitada por la prueba.
} // Termina la ayuda de navegación.

void main() { // Agrupa las pruebas funcionales del Taller 8.
  testWidgets('El login rechaza campos vacíos y espacios y oculta la contraseña', (tester) async { // Comprueba la base de Semana 7.
    await tester.pumpWidget(const MyApp()); // Construye el formulario inicial.
    await tester.tap(find.text('Ingresar')); // Intenta ingresar sin completar los campos.
    await tester.pumpAndSettle(); // Dibuja los mensajes de validación.
    expect(find.text('Ingresa tu usuario.'), findsOneWidget); // Exige completar el nombre.
    expect(find.text('Ingresa tu contraseña.'), findsOneWidget); // Exige completar la contraseña.
    expect(find.byType(AplicacionScreen), findsNothing); // Impide navegar con datos vacíos.
    await tester.enterText(find.byKey(_usuario), '   '); // Introduce un usuario sin caracteres visibles.
    await tester.enterText(find.byKey(_contrasena), '   '); // Introduce una contraseña formada por espacios.
    tester.testTextInput.hide(); // Cierra el teclado antes del segundo intento.
    await tester.ensureVisible(find.text('Ingresar')); // Mantiene accesible el botón con los errores visibles.
    await tester.tap(find.text('Ingresar')); // Repite el envío de datos inválidos.
    await tester.pumpAndSettle(); // Actualiza la validación del formulario.
    expect(tester.state<FormFieldState<String>>(find.byKey(_usuario)).hasError, isTrue); // Rechaza el usuario con espacios.
    expect(tester.state<FormFieldState<String>>(find.byKey(_contrasena)).hasError, isTrue); // Rechaza la contraseña con espacios.
    expect(tester.widget<TextField>(find.byType(TextField).last).obscureText, isTrue); // Mantiene oculta la contraseña.
    expect(find.byType(LoginScreen), findsOneWidget); // Conserva la pantalla de acceso.
    expect(tester.takeException(), isNull); // Descarta errores de interfaz durante la validación.
  }); // Termina la prueba de campos obligatorios.

  testWidgets('El usuario viaja del login a la aplicación y al perfil', (tester) async { // Comprueba el dato entre las tres pantallas.
    await tester.pumpWidget(const MyApp()); // Inicia una aplicación nueva.
    await _ingresar(tester, usuario: '  Jorge Sanaguaray  '); // Introduce espacios alrededor del nombre.
    expect(tester.widget<AplicacionScreen>(find.byType(AplicacionScreen)).usuario, 'Jorge Sanaguaray'); // Comprueba el constructor principal.
    expect(find.text('Bienvenido, Jorge Sanaguaray'), findsOneWidget); // Verifica el saludo personalizado.
    expect(find.byType(LoginScreen), findsNothing); // Mantiene el login fuera de la pantalla activa.
    expect(find.byType(LoginScreen, skipOffstage: false), findsOneWidget); // Conserva la ruta anterior mediante push.
    await _abrirOpcion(tester, 'Perfil'); // Navega al perfil desde el Drawer.
    expect(find.byType(PerfilScreen), findsOneWidget); // Exige la pantalla independiente de perfil.
    expect(tester.widget<PerfilScreen>(find.byType(PerfilScreen)).usuario, 'Jorge Sanaguaray'); // Comprueba el dato recibido.
    expect(find.text('Datos del usuario'), findsOneWidget); // Comprueba el encabezado del perfil.
    expect(find.text('Usuario: Jorge Sanaguaray'), findsOneWidget); // Comprueba el nombre visible.
    expect(find.byIcon(Icons.account_circle), findsOneWidget); // Exige el icono solicitado para Perfil.
    expect(Navigator.of(tester.element(find.byType(PerfilScreen))).canPop(), isTrue); // Conserva la aplicación debajo del perfil.
    await tester.pageBack(); // Utiliza la flecha superior de regreso.
    await tester.pumpAndSettle(); // Espera el regreso a la aplicación.
    expect(find.byType(AplicacionScreen), findsOneWidget); // Recupera la pantalla de origen.
    expect(_estructura(tester).isDrawerOpen, isFalse); // Confirma que el menú se cerró antes de navegar.
    expect(tester.takeException(), isNull); // Descarta errores durante el paso del nombre.
  }); // Termina la prueba del paso de datos.

  testWidgets('Inicio se apila sobre la aplicación y vuelve con el Drawer cerrado', (tester) async { // Comprueba el primer destino del menú.
    await tester.pumpWidget(const MyApp()); // Construye el formulario inicial.
    await _ingresar(tester); // Abre la aplicación con datos válidos.
    await _abrirOpcion(tester, 'Inicio'); // Selecciona la primera opción del Drawer.
    expect(find.byType(InicioScreen), findsOneWidget); // Exige una pantalla Inicio independiente.
    expect(find.text('Pantalla de Inicio'), findsOneWidget); // Comprueba el texto exacto de la consigna.
    expect(find.byIcon(Icons.home), findsOneWidget); // Comprueba el icono solicitado.
    expect(Navigator.of(tester.element(find.byType(InicioScreen))).canPop(), isTrue); // Verifica que se utilizó una nueva ruta.
    await tester.pageBack(); // Pulsa la flecha del AppBar de Inicio.
    await tester.pumpAndSettle(); // Espera el regreso a la aplicación.
    expect(find.byType(AplicacionScreen), findsOneWidget); // Recupera el menú principal.
    expect(_estructura(tester).isDrawerOpen, isFalse); // Descarta que el Drawer permanezca abierto.
    expect(tester.takeException(), isNull); // Descarta errores durante el recorrido.
  }); // Termina la prueba de Inicio.

  testWidgets('Configuración y Cerrar sesión permanecen sin programar', (tester) async { // Respeta el alcance de Taller 8.
    await tester.pumpWidget(const MyApp()); // Construye una sesión nueva.
    await _ingresar(tester); // Accede al menú principal.
    await _abrirMenu(tester); // Abre las cuatro opciones del Drawer.
    expect(find.descendant(of: find.byType(Drawer), matching: find.byType(ListTile)), findsNWidgets(4)); // Exige las cuatro entradas del menú.
    for (final opcion in ['Configuración', 'Cerrar sesión']) { // Revisa las dos opciones pendientes.
      final etiqueta = find.descendant(of: find.byType(Drawer), matching: find.text(opcion)); // Busca la etiqueta en el menú.
      final lista = find.descendant(of: find.byType(Drawer), matching: find.byType(Scrollable)).first; // Permite alcanzar opciones inferiores.
      await tester.scrollUntilVisible(etiqueta, 160, scrollable: lista); // Muestra la entrada que se va a comprobar.
      await tester.pumpAndSettle(); // Espera que el desplazamiento deje la entrada dentro de la pantalla.
      final tile = find.ancestor(of: etiqueta, matching: find.byType(ListTile)); // Obtiene el control completo de la opción.
      expect(tester.widget<ListTile>(tile).onTap, isNull); // Exige que todavía no tenga una acción asignada.
      await tester.tap(etiqueta); // Comprueba el comportamiento real al pulsarla.
      await tester.pumpAndSettle(); // Espera cualquier reacción del menú.
      expect(_estructura(tester).isDrawerOpen, isTrue); // La opción pendiente conserva el Drawer abierto.
      expect(find.byType(AlertDialog), findsNothing); // Descarta una salida de sesión anticipada.
      expect(find.byType(AplicacionScreen), findsOneWidget); // Conserva la aplicación principal.
    } // Termina la revisión de opciones sin programar.
    expect(tester.takeException(), isNull); // Descarta errores al pulsar las opciones pendientes.
  }); // Termina la prueba del alcance del menú.

  testWidgets('Atrás vuelve al login y un segundo ingreso usa el nuevo usuario', (tester) async { // Detecta nombres retenidos de una navegación anterior.
    await tester.pumpWidget(const MyApp()); // Inicia el flujo desde el login.
    await _ingresar(tester, usuario: 'Romina'); // Abre la primera aplicación con un nombre identificable.
    final navegador = Navigator.of(tester.element(find.byType(AplicacionScreen))); // Obtiene el historial principal.
    expect(await navegador.maybePop(), isTrue); // Simula Atrás y verifica que push conservó el login.
    await tester.pumpAndSettle(); // Espera el retorno al formulario anterior.
    expect(find.byType(LoginScreen), findsOneWidget); // Recupera el formulario para un nuevo ingreso.
    await _ingresar(tester, usuario: 'Solange'); // Sustituye el nombre y abre otra ruta principal.
    expect(find.text('Bienvenido, Solange'), findsOneWidget); // Comprueba el saludo de la segunda entrada.
    await _abrirOpcion(tester, 'Perfil'); // Navega al perfil de la segunda entrada.
    expect(find.text('Usuario: Solange'), findsOneWidget); // Comprueba que el perfil muestra el nombre nuevo.
    expect(find.textContaining('Romina'), findsNothing); // Descarta datos visibles del primer ingreso.
    expect(tester.takeException(), isNull); // Descarta errores al reutilizar el login conservado.
  }); // Termina la prueba de un segundo usuario.

  testWidgets('Conserva Acerca de y la tarjeta reutilizable de la base', (tester) async { // Evita perder funcionalidad del proyecto anterior.
    await tester.pumpWidget(const MyApp()); // Construye el login con su acceso informativo.
    await tester.ensureVisible(find.text('Acerca de')); // Desplaza el formulario hasta el botón secundario.
    await tester.tap(find.text('Acerca de')); // Abre la pantalla heredada.
    await tester.pumpAndSettle(); // Espera la transición informativa.
    expect(find.byType(AcercaDeScreen), findsOneWidget); // Conserva la pantalla Acerca de.
    expect(find.byType(TarjetaUae), findsOneWidget); // Conserva el widget reutilizable.
    await tester.pageBack(); // Regresa desde Acerca de al formulario.
    await tester.pumpAndSettle(); // Espera el regreso al login.
    expect(find.byType(LoginScreen), findsOneWidget); // Comprueba que puede continuar el acceso.
    expect(tester.takeException(), isNull); // Descarta errores en la funcionalidad heredada.
  }); // Termina la prueba de continuidad con la base.

  testWidgets('El flujo admite 320 por 568 con texto al doble sin desbordamientos', (tester) async { // Comprueba pantallas pequeñas y texto ampliado.
    tester.view.physicalSize = const Size(320, 568); // Simula la resolución de un teléfono pequeño.
    tester.view.devicePixelRatio = 1; // Iguala medidas físicas y lógicas para esta prueba.
    tester.platformDispatcher.textScaleFactorTestValue = 2; // Duplica el tamaño del texto.
    addTearDown(tester.view.resetPhysicalSize); // Restaura la resolución al terminar.
    addTearDown(tester.view.resetDevicePixelRatio); // Restaura la densidad del dispositivo.
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue); // Restaura la escala de texto.
    await tester.pumpWidget(const MyApp()); // Construye el login en el espacio reducido.
    expect(tester.takeException(), isNull); // Descarta desbordamientos iniciales.
    await _ingresar(tester, usuario: 'Estudiante de la Universidad Agraria'); // Introduce un nombre largo y accede.
    expect(tester.takeException(), isNull); // Descarta desbordamientos del saludo personalizado.
    for (final opcion in ['Inicio', 'Perfil']) { // Recorre las dos pantallas programadas.
      await _abrirOpcion(tester, opcion); // Abre la opción aunque el menú necesite desplazarse.
      expect(tester.takeException(), isNull, reason: 'Desbordamiento al abrir $opcion'); // Detecta errores en la pantalla visitada.
      await tester.pageBack(); // Regresa mediante la flecha superior.
      await tester.pumpAndSettle(); // Espera el fin de la transición.
      expect(_estructura(tester).isDrawerOpen, isFalse); // Comprueba el cierre del menú al regresar.
    } // Termina el recorrido de pantallas con texto ampliado.
    await _abrirMenu(tester); // Reabre el menú para comprobar su opción inferior.
    await _seleccionarOpcion(tester, 'Cerrar sesión'); // Alcanza la entrada pendiente con desplazamiento.
    expect(_estructura(tester).isDrawerOpen, isTrue); // Confirma que la opción inferior sigue sin programar.
    expect(tester.takeException(), isNull); // Descarta errores al finalizar el recorrido reducido.
  }); // Termina la prueba de adaptación de la interfaz.
} // Termina el conjunto de pruebas del Taller 8.
