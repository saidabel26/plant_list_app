# Plant List App 🌱

Una aplicación móvil desarrollada en **Flutter** diseñada para demostrar la implementación práctica y eficiente de una base de datos local utilizando SQLite. 

Esta aplicación permite a los usuarios gestionar un catálogo personal de especies de plantas, aplicando conceptos fundamentales de persistencia de datos (CRUD) directamente en el dispositivo.

## Características Principales

- **Añadir Especies:** Permite registrar el nombre de nuevas especies de plantas.
- **Visualización Dinámica:** Las plantas guardadas se leen desde la base de datos y se muestran en una lista.
- **Persistencia de Datos Local:** Toda la información se almacena de forma segura y permanente en el almacenamiento del dispositivo utilizando la librería `sqflite`.
- **Eliminación de Registros:** Opción para borrar especies de la lista y de la base de datos de manera definitiva.

## Tecnologías y Paquetes Utilizados

- **[Flutter](https://flutter.dev/):** Framework de UI para crear la aplicación móvil compilada nativamente.
- **[Dart](https://dart.dev/):** Lenguaje de programación principal.
- **[Sqflite](https://pub.dev/packages/sqflite):** Plugin de SQLite para Flutter que proporciona control completo sobre la base de datos local.
- **[Path](https://pub.dev/packages/path):** Utilidad para manejar operaciones de manipulación de rutas de archivos de manera multiplataforma (necesario para definir la ubicación de la base de datos).

## Enfoque del Proyecto

El proyecto está diseñado con un enfoque directo y minimalista, ideal para entender el flujo de datos. La lógica principal se encuentra centralizada en `lib/main.dart` para demostrar la interacción directa con SQLite sin sobrecarga arquitectónica o de navegación.

Las operaciones principales de la base de datos demostradas incluyen:
- `openDatabase`: Para inicializar y crear la estructura de la tabla `plants`.
- `db.insert`: Para registrar nuevos elementos (Create).
- `db.query`: Para leer todos los registros (Read).
- `db.delete`: Para eliminar registros mediante su identificador único (Delete).

## Cómo Ejecutarlo

1. Asegúrate de tener el entorno de [Flutter](https://docs.flutter.dev/get-started/install) configurado en tu equipo.
2. Clona este repositorio localmente.
3. Abre una terminal en la raíz del proyecto y ejecuta `flutter pub get` para descargar e instalar las dependencias necesarias.
4. Conecta tu dispositivo Android o inicia un emulador.
5. Ejecuta `flutter run` para correr la aplicación, o si deseas generar el instalable de producción, usa el comando `flutter build apk --release`.
