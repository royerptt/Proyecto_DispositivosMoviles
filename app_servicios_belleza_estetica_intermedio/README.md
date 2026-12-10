# Aplicación de servicios de belleza y estética

Aplicación móvil desarrollada con Flutter para administrar clientes, servicios de belleza y citas, y consultar reportes de actividad.

## Cómo ejecutar la aplicación

### Requisitos

- Flutter instalado y configurado.
- Una versión de Flutter (`^3.13.7`, definida en `pubspec.yaml`).

Comprueba que Flutter esté disponible y que el dispositivo aparezca:

```powershell
flutter doctor
flutter devices
```

Abre PowerShell en la carpeta que contiene `pubspec.yaml` y ejecuta:

```powershell
flutter pub get
flutter run
```

Si ejecutas los comandos desde la carpeta raíz del repositorio, primero entra a la carpeta de la aplicación:

```powershell
cd .\app_servicios_belleza_estetica_intermedio
flutter pub get
flutter run
```

Para escoger un dispositivo concreto, utiliza el identificador que muestra `flutter devices`:

```powershell
flutter run -d <device_id>
```

## Funcionalidades

- **Inicio y resumen:** muestra indicadores del día, citas y un resumen de actividad reciente.
- **Clientes:** consulta la lista, busca clientes, revisa sus detalles y registra nuevos clientes.
- **Servicios:** consulta los servicios disponibles y registra nuevos servicios.
- **Citas:** agenda citas seleccionando cliente, servicio, fecha y estado; permite revisar la lista y cambiar el estado de las citas.
- **Agenda diaria:** consulta las citas de un día y marca citas como atendidas, canceladas o pendientes.
- **Validación de horarios:** evita que una cita activa se cruce con otra, tomando en cuenta la duración de cada servicio.
- **Reportes:** muestra indicadores, gráficos y resúmenes para periodos de 7, 15 o 30 días. Los reportes consideran las citas atendidas.
- **Audio de fondo:** la pantalla de inicio permite activar o pausar la música.

## Datos de demostración y almacenamiento

La aplicación inicia con clientes y servicios de ejemplo, además de citas de demostración fijas distribuidas durante los últimos siete días para mostrar la agenda y los reportes. No se generan citas aleatorias. Los datos se mantienen en memoria mientras la aplicación está abierta: no hay una base de datos ni almacenamiento persistente configurado, por lo que los cambios se pierden al cerrar o reiniciar la aplicación.

## Tecnologías y dependencias

- **Flutter / Dart** para la interfaz y la lógica de la aplicación.
- **`fl_chart`** para los gráficos de evolución y distribución por categoría.
- **`audioplayers`** para reproducir el audio de fondo.
- **`flutter_lints`** como conjunto de reglas de análisis estático.

## Estructura del proyecto

```text
lib/
  data/       Repositorio compartido y operaciones sobre los datos
  models/     Modelos de clientes, servicios, citas y reportes
  screens/    Pantallas de inicio, agenda, formularios, listas y reportes
  theme/      Colores y estilos de la aplicación
  widgets/    Componentes reutilizables, como gráficos
  main.dart   Punto de entrada de la aplicación
assets/
  images/     Imágenes utilizadas por las pantallas
  sounds/     Audio de fondo
```

## Gestión del estado

El repositorio compartido extiende `ChangeNotifier`. Las pantallas que dependen de esos datos usan `ListenableBuilder` para reconstruirse cuando el repositorio notifica cambios. `setState` se utiliza para estado local de cada pantalla, como filtros, selecciones y controles del formulario.
