import 'package:flutter/material.dart'; // Permite interactuar con los controles reales.
import 'package:flutter_test/flutter_test.dart'; // Proporciona las verificaciones del recorrido.
import 'package:integration_test/integration_test.dart'; // Ejecuta la prueba y captura pantallas Android.
import 'package:taller_8_menu_uae/main.dart' as app; // Inicia la misma aplicación del taller.
import 'package:taller_8_menu_uae/diseno/aplicacion.dart'; // Identifica la pantalla del menú.
import 'package:taller_8_menu_uae/diseno/inicio.dart'; // Identifica el destino Inicio.
import 'package:taller_8_menu_uae/diseno/login.dart'; // Identifica el formulario inicial.
import 'package:taller_8_menu_uae/diseno/perfil.dart'; // Identifica el destino Perfil.

ScaffoldState _estructura(WidgetTester tester) { // Localiza la estructura de la aplicación activa.
  final pantalla = find.byType(AplicacionScreen); // Limita la búsqueda a la ruta principal.
  final scaffold = find.descendant(of: pantalla, matching: find.byType(Scaffold)).first; // Localiza el Scaffold del Drawer.
  return tester.state<ScaffoldState>(scaffold); // Devuelve el estado del menú principal.
} // Termina la búsqueda de la estructura.

Future<void> _abrirMenu(WidgetTester tester) async { // Comparte la apertura del Drawer.
  _estructura(tester).openDrawer(); // Abre el menú lateral de la sesión actual.
  await tester.pumpAndSettle(); // Espera el final de la animación de apertura.
} // Termina la ayuda de apertura.

Future<void> _seleccionarOpcion(WidgetTester tester, String opcion) async { // Selecciona una opción con el menú abierto.
  final destino = find.descendant(of: find.byType(Drawer), matching: find.text(opcion)); // Busca la etiqueta dentro del menú.
  final lista = find.descendant(of: find.byType(Drawer), matching: find.byType(Scrollable)).first; // Obtiene el desplazamiento del Drawer.
  await tester.scrollUntilVisible(destino, 160, scrollable: lista); // Hace visible la opción en pantallas de distinto tamaño.
  await tester.pumpAndSettle(); // Espera que termine el desplazamiento antes de pulsar la opción.
  await tester.tap(destino); // Pulsa el elemento del menú.
  await tester.pumpAndSettle(); // Espera la reacción y cualquier transición de pantalla.
} // Termina la ayuda de selección.

Future<void> _capturar(IntegrationTestWidgetsFlutterBinding binding, WidgetTester tester, String nombre) async { // Captura una pantalla estabilizada.
  await tester.pumpAndSettle(); // Espera que terminen las animaciones antes de la imagen.
  await binding.takeScreenshot(nombre); // Incorpora el PNG al resultado de integración.
} // Termina la ayuda de captura.

void main() { // Define el recorrido que se ejecuta dentro de Android.
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized(); // Conecta Flutter con el ejecutor de integración.
  testWidgets('Login, Inicio y Perfil transportan el usuario y permiten volver', (tester) async { // Comprueba el alcance completo del Taller 8.
    app.main(); // Arranca la aplicación real desde su punto de entrada.
    await tester.pumpAndSettle(); // Espera el primer dibujo del formulario.
    await binding.convertFlutterSurfaceToImage(); // Prepara Android para capturar la superficie de Flutter.
    await tester.pumpAndSettle(); // Dibuja un cuadro después de preparar las capturas.
    expect(find.byType(LoginScreen), findsOneWidget); // Exige que el recorrido comience en el login.
    await _capturar(binding, tester, 'login'); // Guarda el formulario inicial.

    await tester.tap(find.text('Ingresar')); // Solicita entrar sin completar los campos.
    await tester.pumpAndSettle(); // Dibuja los errores de validación.
    expect(tester.state<FormFieldState<String>>(find.byKey(const ValueKey('usuario'))).hasError, isTrue); // Rechaza el usuario vacío.
    expect(tester.state<FormFieldState<String>>(find.byKey(const ValueKey('contrasena'))).hasError, isTrue); // Rechaza la contraseña vacía.
    await _capturar(binding, tester, 'validacion'); // Guarda las indicaciones de campos obligatorios.

    await tester.enterText(find.byKey(const ValueKey('usuario')), 'Jorge'); // Escribe el nombre que debe llegar a Perfil.
    await tester.enterText(find.byKey(const ValueKey('contrasena')), 'clave123'); // Completa una contraseña de demostración.
    FocusManager.instance.primaryFocus?.unfocus(); // Cierra el teclado real antes de navegar.
    await tester.pumpAndSettle(); // Espera que el teclado Android termine de ocultarse.
    await tester.ensureVisible(find.text('Ingresar')); // Hace visible el botón del formulario.
    await tester.tap(find.text('Ingresar')); // Envía los datos válidos.
    await tester.pumpAndSettle(); // Espera que se abra la aplicación principal.
    expect(find.byType(AplicacionScreen), findsOneWidget); // Comprueba la pantalla de la aplicación.
    expect(find.text('Bienvenido, Jorge'), findsOneWidget); // Comprueba el saludo con el dato del login.
    expect(find.byType(LoginScreen, skipOffstage: false), findsOneWidget); // Verifica que push conserva el formulario anterior.
    await _capturar(binding, tester, 'aplicacion'); // Guarda el saludo personalizado.

    await _abrirMenu(tester); // Abre las opciones de navegación de la aplicación.
    for (final opcion in ['Inicio', 'Perfil', 'Configuración', 'Cerrar sesión']) { // Verifica los cuatro nombres del Drawer.
      expect(find.descendant(of: find.byType(Drawer), matching: find.text(opcion)), findsOneWidget); // Exige la etiqueta de cada opción.
    } // Termina la comprobación de las opciones del menú.
    await _capturar(binding, tester, 'menu'); // Guarda el menú abierto con sus cuatro entradas.

    await _seleccionarOpcion(tester, 'Inicio'); // Abre Inicio desde el menú ya abierto.
    expect(find.byType(InicioScreen), findsOneWidget); // Comprueba su pantalla independiente.
    expect(find.text('Pantalla de Inicio'), findsOneWidget); // Exige el mensaje exacto del taller.
    expect(find.byIcon(Icons.home), findsOneWidget); // Exige el icono de Inicio.
    expect(Navigator.of(tester.element(find.byType(InicioScreen))).canPop(), isTrue); // Verifica que la ruta permite volver.
    await _capturar(binding, tester, 'inicio'); // Guarda el icono y el texto de Inicio.
    await tester.pageBack(); // Regresa con la flecha superior de Inicio.
    await tester.pumpAndSettle(); // Espera el regreso a la aplicación.
    expect(_estructura(tester).isDrawerOpen, isFalse); // Confirma que el Drawer se cerró antes del push.

    await _abrirMenu(tester); // Abre nuevamente el menú de la aplicación.
    await _seleccionarOpcion(tester, 'Perfil'); // Navega al perfil usando la segunda opción.
    expect(find.byType(PerfilScreen), findsOneWidget); // Comprueba la pantalla independiente de Perfil.
    expect(tester.widget<PerfilScreen>(find.byType(PerfilScreen)).usuario, 'Jorge'); // Comprueba el parámetro recibido.
    expect(find.text('Datos del usuario'), findsOneWidget); // Comprueba el encabezado del perfil.
    expect(find.text('Usuario: Jorge'), findsOneWidget); // Comprueba que el nombre recibido se muestra.
    expect(find.byIcon(Icons.account_circle), findsOneWidget); // Exige el icono de Perfil.
    await _capturar(binding, tester, 'perfil'); // Guarda la evidencia del paso de datos.
    await tester.pageBack(); // Regresa a la aplicación desde Perfil.
    await tester.pumpAndSettle(); // Espera el fin de la transición de regreso.
    expect(_estructura(tester).isDrawerOpen, isFalse); // Confirma que el menú también quedó cerrado al abrir Perfil.

    await _abrirMenu(tester); // Reabre el menú para comprobar las opciones pendientes.
    for (final opcion in ['Configuración', 'Cerrar sesión']) { // Recorre las dos entradas sin programar.
      final etiqueta = find.descendant(of: find.byType(Drawer), matching: find.text(opcion)); // Localiza la etiqueta pendiente.
      final tile = find.ancestor(of: etiqueta, matching: find.byType(ListTile)); // Localiza el control de esa opción.
      expect(tester.widget<ListTile>(tile).onTap, isNull); // Verifica que no se adelantó su implementación.
      await _seleccionarOpcion(tester, opcion); // Comprueba la pulsación real de la entrada pendiente.
      expect(_estructura(tester).isDrawerOpen, isTrue); // La opción conserva el menú abierto.
      expect(find.byType(AlertDialog), findsNothing); // Descarta una confirmación de salida fuera del alcance.
    } // Termina la comprobación de las opciones pendientes.
    _estructura(tester).closeDrawer(); // Cierra el menú para comprobar el regreso al login.
    await tester.pumpAndSettle(); // Espera que termine de cerrarse el Drawer.
    final navegador = Navigator.of(tester.element(find.byType(AplicacionScreen))); // Obtiene el historial principal.
    expect(await navegador.maybePop(), isTrue); // Simula Atrás y verifica el login conservado por push.
    await tester.pumpAndSettle(); // Espera el regreso al formulario inicial.
    expect(find.byType(LoginScreen), findsOneWidget); // Comprueba que el formulario vuelve a estar activo.
    expect(tester.takeException(), isNull); // Descarta errores durante todo el recorrido Android.
  }, timeout: const Timeout(Duration(minutes: 3))); // Da tiempo a las capturas y transiciones del emulador.
} // Termina la prueba de integración del Taller 8.
