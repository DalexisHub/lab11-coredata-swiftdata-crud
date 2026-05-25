# Laboratorio 11 - Core Data y SwiftData

Este repositorio contiene el desarrollo completo del Laboratorio 11 del curso 
de Programación en Móviles Avanzado. El laboratorio está enfocado en el manejo 
de datos persistentes en aplicaciones iOS usando Core Data, SwiftData, 
UIKit y SwiftUI.

## Contenido del proyecto

El proyecto está dividido en dos actividades principales y un reto final.

---

## Actividad 01: UIKit + Core Data

En esta actividad se desarrolló una aplicación usando UIKit y Core Data 
para gestionar una lista de contactos.

### Funcionalidades implementadas
- Creación de proyecto iOS con Storyboard.
- Uso de Navigation Controller.
- Implementación de TableView.
- Creación de entidad `Contacto` en Core Data.
- Registro de contactos mediante una alerta.
- Listado de contactos en una tabla.
- Eliminación de contactos deslizando hacia la izquierda.
- Persistencia de datos usando Core Data.

### Entidad utilizada

```text
Contacto
- nombre: String
- telefono: String
- direccion: String
Actividad 02: SwiftUI + SwiftData
En esta actividad se desarrolló una aplicación usando SwiftUI y SwiftData
para gestionar alumnos.

Funcionalidades implementadas
Creación de proyecto con SwiftUI.

Configuración de SwiftData.

Creación del modelo Alumno.

Uso de ModelContainer.

Registro de nuevos alumnos.

Listado de alumnos.

Vista de detalle del alumno seleccionado.

Eliminación de registros.

Persistencia de datos usando SwiftData.

Modelo utilizado
Plaintext
Alumno
- idAlumno: UUID
- apellido: String
- nombre: String
- dni: String
Reto Final: CRUD de Productos
Como parte final del laboratorio, se desarrolló una aplicación CRUD para
productos usando SwiftUI y SwiftData.

Funcionalidades implementadas
Registro de productos.

Listado de productos.

Edición de productos.

Eliminación de productos.

Persistencia de datos.

Cards visuales para mostrar cada producto.

Imagen de fondo para las tarjetas de productos.

Modelo utilizado
Plaintext
Producto
- idProducto: UUID
- nombre: String
- precio: Double
- stock: Int
- categoria: String
Tecnologías utilizadas
Swift y Xcode

UIKit y SwiftUI

Core Data y SwiftData

Storyboard

SQLite

Estructura general
Plaintext
Lab11CoreDataSwiftData/
│
├── Lab11CoreDataSwiftData/
│   ├── ViewController.swift
│   ├── Main.storyboard
│   └── Lab11CoreDataSwiftData.xcdatamodeld
│
├── Actividad02SwiftData/
│   ├── Actividad02SwiftDataApp.swift
│   ├── ContentView.swift
│   ├── Alumno.swift
│   ├── Producto.swift
│   └── ModeloContainerProvider.swift
│
└── README.md
Cómo ejecutar el proyecto
Clonar el repositorio:

Bash
git clone URL_DEL_REPOSITORIO
2. **Abrir el proyecto en Xcode:**
   ```bash
   open Lab11CoreDataSwiftData.xcodeproj
Seleccionar el target correspondiente.

Ejecutar la aplicación: Presiona Command + R.

Conclusiones
Se logró implementar persistencia de datos usando Core Data y SwiftData,
permitiendo conservar la información aunque la app se cierre.

Se desarrollaron operaciones CRUD completas para registrar, visualizar,
editar y eliminar información dentro de una aplicación iOS.

El laboratorio permitió comparar UIKit y SwiftUI, destacando que SwiftUI
facilita la creación de interfaces modernas y rápidas, mientras que UIKit
permite comprender mejor el manejo clásico de vistas y controles.

Autor

Desarrollado por Alexis como parte del Laboratorio 11 de Programación en Móviles Avanzado.
