# Mi Agenda Escolar

Mi Agenda Escolar es una aplicación móvil de gestión y organización académica diseñada especialmente para estudiantes. Permite administrar pendientes, tareas, exámenes y proyectos de manera práctica, sencilla e intuitiva, ayudando a mejorar la productividad y el control del tiempo escolar directamente desde el dispositivo.

## Características principales

• **Calendario Interactivo:** Visualización y filtrado de pendientes por día utilizando una interfaz limpia basada en `TableCalendar`.
• **Persistencia Local (CRUD Completo):** Creación, lectura y eliminación de tareas almacenadas de forma segura y permanente en el dispositivo mediante **SQLite**.
• **Sistema Visual de Prioridades:** Clasificación de la importancia de cada pendiente representado por estrellas con códigos de color dinámicos (Alta -> Rojo, Media -> Naranja, Baja -> Gris).
• **Categorización Académica:** Organización de las actividades según su tipo (Tarea, Examen, Proyecto u Otro) con iconografía escolar dedicada.
• **Vista Nocturna (Dark Mode):** Soporte nativo y adaptativo para modo oscuro, ideal para jornadas de estudio nocturnas sin fatiga visual.
• **Pantalla de Acceso Segura:** Control de entrada a la agenda mediante un flujo de Login inicial.

## Tecnologías utilizadas

• **Flutter** (Framework de desarrollo móvil UI)
• **Dart** (Lenguaje de programación)
• **SQLite / sqflite** (Base de datos local para persistencia)
• **VS Code / Android Studio** (Entornos de desarrollo)

## Estructura de la Base de Datos (SQLite)

La aplicación gestiona los datos localmente a través de una tabla automatizada con los siguientes campos clave:
* `id`: Identificador único autoincrementable.
* `materia`: Nombre de la asignatura o pendiente académico.
* `fecha`: Fecha y hora de entrega (almacenada y procesada como objeto cronológico).
* `tipo_tarea`: Categoría de la actividad (Tarea, Examen, Proyecto, etc.).
* `prioridad`: Nivel de urgencia asignado.
* `color_estrella`: Valor hexadecimal entero para renderizar el color de la estrella de importancia.
* `completada`: Estado del pendiente (Mapeado eficientemente como bit entero 0 o 1).

## Instalación para Desarrollo

1. **Clonar el repositorio:**

```bash
git clone https://github.com/iisnathanaelcano/app_agenda

```

2. **Entrar a la carpeta del Proyecto**

```bash
cd app_agenda
```

3. **Descargar e Instalar Dependencias**

```bash
name: agenda_agenda
description: "Proyecto de Agenda Académica con base de datos SQLite y notificaciones locales."
publish_to: 'none'

version: 1.0.0+1

environment:
  sdk: '>=3.0.0 <4.0.0'

dependencies:
  flutter:
    sdk: flutter

  cupertino_icons: ^1.0.6

  sqflite: ^2.3.0
  path: ^1.8.3

  table_calendar: ^3.1.2

  flutter_local_notifications: ^17.0.0
  timezone: ^0.9.4

dev_dependencies:
  flutter_test:
    sdk: flutter

  flutter_lints: ^3.0.0

flutter:
  uses-material-design: true
```
#Escribir el siguiente comando para descargar las dependencias.

```bash
flutter pub get
```

4. **Ejecutar Aplicación**

```bash
flutter run
```

5. **Uso e Instalación de Aplicación**

## Instalación mediante APK

1. Descargar el archivo APK

```bash
 flutter build apk --split-per-abi
```

2. Abrir el archivo desde el dispositivo móvil.
3. Aceptar permisos de instalación si el dispositivo lo solicita.
4. Esperar a que finalice la instalación.
5. Abrir la aplicación e iniciar sesión.

## Uso de la aplicación

1. Abrir la aplicación.
2. Iniciar sesión con:
• Usuario: admin
• Contraseña: 1234
3. Seleccionar un día en el calendario
3. Agregar nuevas tareas usando el boton con simbolo "+"
4. Asignar nombre y categorias de la tarea
5. Visualizar tareas dando click en el día de preferencia
7. Marcar tareas como completadas usando el checkbox.
8. Eliminar tareas realizadas dando click en el icono de cesto de basura

## Objetivo del proyecto

Diseñar e implementar una aplicación de calendario con una interfaz moderna y amigable que facilite la organización, consulta y seguimiento de actividades académicas, mejorando la experiencia del usuario mediante una navegación sencilla y una presentación visual atractiva