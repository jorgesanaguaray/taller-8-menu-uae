# Taller 8 - Semana 8

**Programación de las opciones del menú: Inicio y Perfil con paso de datos en Flutter.**

Universidad Agraria del Ecuador · Ciencias de la Computación, modalidad en línea.
Lenguaje de Programación 5 · Sexto semestre · Ing. Bryan Vélez MSc.

## Grupo 6 · Paralelo 6SB

1. Luna Peñafiel Romina
2. Pérez Abad Evelyn
3. Saa Chichande Solange
4. Sanaguaray Gusqui Jorge
5. Solís Calderón Dayanna

## Funcionamiento

El proyecto reutiliza el login validado y el menú lateral de la base disponible en `tarea_4_menu_uae`, adaptados al alcance del Taller 8. Se conserva también la pantalla Acerca de de los trabajos anteriores. Esta carpeta es independiente y contiene el proyecto completo para Android y web.

1. Completa **Usuario** y **Contraseña** y pulsa **Ingresar**. Los campos vacíos o formados solo por espacios se rechazan. Es un login de práctica: acepta cualquier usuario y contraseña no vacíos, sin consultar un servidor.
2. `Navigator.push` abre `AplicacionScreen` y envía el nombre de usuario sin espacios en los extremos. El cuerpo muestra **Bienvenido, nombre**.
3. Abre el menú lateral desde el botón de la barra superior.
4. **Inicio** cierra el Drawer con `Navigator.pop` y abre `InicioScreen` con `Navigator.push`. Su propio `Scaffold` y `AppBar` muestran un icono `Icons.home` y **Pantalla de Inicio**, centrados.
5. **Perfil** cierra el Drawer y abre `PerfilScreen(usuario: usuario)` con `Navigator.push`. Su propio `Scaffold` y `AppBar` muestran `Icons.account_circle`, **Datos del usuario** y **Usuario: nombre**.
6. La flecha superior de Inicio y Perfil regresa a Aplicación con el Drawer cerrado.

**Configuración** y **Cerrar sesión** permanecen visibles sin `onTap`, pendientes según la consigna de esta semana. La flecha Atrás de Aplicación regresa al login porque se utiliza `Navigator.push`.

## Paso de datos

```text
LoginScreen
  usuarioController.text.trim()
          |
          v
AplicacionScreen(usuario: ...)
  final String usuario
  Bienvenido, $usuario
          |
          v
PerfilScreen(usuario: usuario)
  final String usuario
  Usuario: $usuario
```

En Aplicación y Perfil el constructor exige `required this.usuario`. Cada línea no vacía de código Dart de la aplicación y de las pruebas está comentada en español, incluidos los cierres de bloques.

## Archivos principales

| Archivo | Responsabilidad |
| --- | --- |
| `lib/main.dart` | Arranque, tema compartido y login inicial. |
| `lib/diseno/login.dart` | Validación del formulario y envío del usuario. |
| `lib/diseno/aplicacion.dart` | Saludo y Drawer; cierre del menú y navegación a Inicio y Perfil. |
| `lib/diseno/inicio.dart` | Pantalla Inicio como `StatelessWidget`. |
| `lib/diseno/perfil.dart` | Pantalla Perfil como `StatelessWidget` y recepción del nombre. |
| `lib/presentation/` | Pantalla Acerca de y tarjeta conservadas de la base. |
| `test/widget_test.dart` | Validación, navegación, datos y adaptación a pantallas pequeñas. |
| `integration_test/menu_test.dart` | Recorrido de la app en Android y capturas. |
| `test_driver/integration_test.dart` | Guarda las capturas del emulador en `docs/capturas/`. |

## Abrir y ejecutar

Preparado con **Flutter 3.47.7** y **Dart 3.13.5**. Clona el repositorio o descomprime el ZIP y abre la carpeta que contiene `pubspec.yaml` en Android Studio o Visual Studio Code con los complementos Flutter y Dart.

```sh
git clone https://github.com/jorgesanaguaray/taller-8-menu-uae.git
cd taller-8-menu-uae
```

Desde esa carpeta:

```sh
flutter pub get
flutter analyze
flutter test
flutter devices
flutter run
```

Inicia un emulador Android desde Device Manager o conecta un teléfono con depuración USB. Si hay varios dispositivos, usa `flutter run -d ID_DEL_DISPOSITIVO`. Android Studio debe tener configurados el SDK Android y un JDK compatible. Las rutas locales del equipo no se incluyen en el ZIP; Flutter vuelve a generarlas.

Para ejecutar el recorrido de integración y regenerar las capturas:

```sh
flutter drive -d emulator-5554 --driver=test_driver/integration_test.dart --target=integration_test/menu_test.dart
```

Sustituye el identificador si `flutter devices` muestra otro emulador. La plataforma web también está incluida y puede abrirse con `flutter run -d chrome`.

## Comprobación manual

1. Pulsa Ingresar sin datos y comprueba los dos mensajes de validación.
2. Ingresa `Jorge` y una contraseña no vacía. Comprueba **Bienvenido, Jorge**.
3. Abre Inicio desde el menú. Comprueba **Pantalla de Inicio** y regresa con la flecha.
4. Abre Perfil. Comprueba **Usuario: Jorge** y regresa con la flecha.
5. Comprueba que el Drawer está cerrado al volver de ambas pantallas.
6. Comprueba que Configuración y Cerrar sesión no abren pantallas ni ejecutan acciones.
7. Regresa al login con Atrás, escribe otro nombre y comprueba que Perfil recibe el nuevo usuario.

## Capturas de la ejecución

| Login | Validación |
| --- | --- |
| <img src="docs/capturas/login.png" width="230" alt="Login del Grupo 6"> | <img src="docs/capturas/validacion.png" width="230" alt="Validación de campos obligatorios"> |

| Aplicación | Menú lateral |
| --- | --- |
| <img src="docs/capturas/aplicacion.png" width="230" alt="Bienvenido, Jorge"> | <img src="docs/capturas/menu.png" width="230" alt="Las cuatro opciones del Drawer"> |

| Inicio | Perfil |
| --- | --- |
| <img src="docs/capturas/inicio.png" width="230" alt="Icono de casa y Pantalla de Inicio"> | <img src="docs/capturas/perfil.png" width="230" alt="Perfil con el usuario Jorge"> |

## Verificación realizada

Comprobado el **3 de diciembre de 2026**, con Flutter 3.47.7 y Dart 3.13.5:

- `flutter analyze --no-pub`: sin incidencias.
- `flutter test --no-pub`: **7 pruebas aprobadas**. Cubren validación, navegación, paso de datos, segundo usuario, funciones conservadas y pantalla de 320 × 568 con texto al doble.
- `flutter build apk --debug --no-pub`: compilación correcta del APK Android.
- `flutter drive ... --no-pub`: recorrido aprobado en el emulador **Pixel 5, Android 17 (API 37)**, resolución 1080 × 2340. Verifica Inicio, Perfil, usuario recibido, regreso con el Drawer cerrado y opciones pendientes sin acción.
- Las seis capturas proceden de esa ejecución real y se revisaron visualmente.
- Los **10 archivos Dart** de aplicación y pruebas tienen comentario en cada línea de código no vacía.

## Entrega

Repositorio del **Grupo 6**: [taller-8-menu-uae](https://github.com/jorgesanaguaray/taller-8-menu-uae).

Puedes entregar este enlace o subir **taller_8_grupo_6.zip** a la actividad Taller 8 del aula virtual Moodle. Ambos contienen el código completo, configuración de plataformas, pruebas, capturas y este documento. En GitHub, **Code → Download ZIP** también permite descargar el proyecto. Se excluyen archivos generados como `.dart_tool/`, `build/`, cachés de Gradle y rutas locales; no hacen falta para abrir el proyecto.
