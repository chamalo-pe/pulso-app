# chamalo_app

Aplicación móvil Flutter creada como base para **Chamalo App**.

Actualmente el proyecto ya cuenta con una base técnica inicial:

- estructura base en `lib/app`, `lib/core` y `lib/features`;
- punto de entrada limpio en `lib/main.dart`;
- `MaterialApp` centralizado en `lib/app/app.dart`;
- tema, colores, gradientes, radios, espaciado, motion y estilos de texto centralizados;
- pantalla inicial propia en `features/splash` con CTA animado;
- panel inicial de login en `features/auth`;
- navegación centralizada con GoRouter;
- estado mock de sesión con Riverpod;
- pantallas placeholder para el mapa inicial del socio;
- prueba widget actualizada en `test/widget_test.dart`;
- soporte inicial para Android e iOS;
- paquete Android `com.chamalo.chamalo_app`;
- versión `1.0.0+1`;
- SDK Dart `^3.13.5`.

La visión funcional descrita en este documento es una guía de producto y roadmap. La autenticación real, integraciones, arquitectura por features completa y dependencias avanzadas todavía no están implementadas.

## Estado del Proyecto

### Implementado

- Proyecto Flutter creado con nombre `chamalo_app`.
- Plataforma Android configurada.
- Plataforma iOS generada.
- `flutter_lints` configurado mediante `analysis_options.yaml`.
- Dependencia `cupertino_icons`.
- Estructura inicial separada por `app`, `core` y `features`.
- Tema visual base centralizado.
- Pantalla inicial animada de Chamalo.
- Panel inicial de login con correo y contraseña.
- GoRouter configurado con rutas iniciales.
- Riverpod configurado con sesión mock.
- Redirección básica según sesión.
- Pantallas placeholder para home, membresía, rutinas, progreso, perfil, notificaciones y trainer.
- Prueba básica de renderizado.
- Nombre visible inicial configurado como `Chamalo`.

### Pendiente

- Definir nombre visible final de la app.
- Integrar autenticación.
- Conectar backend.
- Definir flujos de socio y trainer.
- Configurar ambientes.
- Configurar notificaciones y tiempo real cuando sean necesarios.

## Requisitos

- Flutter instalado.
- Android Studio configurado.
- Android SDK instalado.
- Un emulador Android o dispositivo físico.

Para compilar en iOS también se requiere macOS con Xcode.

## Instalación

Desde la carpeta del proyecto:

```bash
flutter pub get
```

Validar la instalación local:

```bash
flutter doctor
```

Ejecutar la app:

```bash
flutter run
```

Ejecutar pruebas:

```bash
flutter test
```

## Stack Actual

- **Flutter**: framework principal.
- **Dart**: lenguaje de desarrollo.
- **Material 3**: base visual de componentes Flutter.
- **flutter_lints**: reglas de análisis.
- **cupertino_icons**: iconos estilo iOS.
- **GoRouter**: navegación declarativa.
- **Riverpod**: gestión de estado.

## Stack Previsto

Estas dependencias pueden agregarse cuando el producto las necesite. No forman parte del proyecto actual.

- **Dio**: consumo de API REST.
- **Freezed + json_serializable**: modelos inmutables y serialización.
- **SignalR client**: comunicación en tiempo real con backend .NET.
- **Firebase Cloud Messaging**: notificaciones push.
- **Flutter Secure Storage**: almacenamiento seguro de tokens.
- **Isar** u otra alternativa local: caché y almacenamiento offline.
- **Rive**: animaciones y microinteracciones.
- **fl_chart**: gráficos de progreso.
- **mobile_scanner**: lectura de QR.

## Visión del Producto

Chamalo App apunta a centralizar la experiencia del socio dentro del gimnasio:

- consultar membresía;
- realizar check-in;
- visualizar rutinas;
- registrar progreso;
- solicitar asistencia de un trainer;
- recibir notificaciones;
- gestionar su perfil.

También se contempla un flujo para trainers:

- recibir solicitudes de socios;
- aceptar o rechazar solicitudes;
- atender al socio;
- finalizar la atención.

## Arquitectura Recomendada

Cuando el proyecto deje de ser la plantilla inicial, se recomienda migrar gradualmente hacia una estructura como esta:

```text
lib/
├── app/
│   ├── config/
│   ├── router/
│   ├── theme/
│   └── app.dart
├── core/
│   ├── api/
│   ├── errors/
│   ├── storage/
│   ├── utils/
│   └── widgets/
├── features/
│   ├── auth/
│   ├── home/
│   ├── membership/
│   ├── routines/
│   ├── progress/
│   ├── trainer/
│   ├── notifications/
│   └── profile/
└── main.dart
```

Cada feature puede organizarse internamente así:

```text
feature/
├── data/
├── domain/
└── presentation/
```

No es necesario aplicar Clean Architecture de forma rígida desde el primer día. La prioridad inicial es mantener una separación clara entre UI, lógica y acceso a datos.

## Flujos Previstos

### Socio

```text
Bienvenida
   ↓
Login
   ├── Recuperar contraseña
   ↓
Inicio
   ├── Membresía / QR
   │      ↓
   │   Check-in
   ├── Rutinas
   │      ↓
   │   Rutina de hoy
   │      ↓
   │   Detalle de ejercicio
   ├── Progreso
   │      ↓
   │   Estadísticas
   ├── Perfil
   ├── Notificaciones
   └── Solicitar trainer
          ↓
      Confirmación
          ↓
      Buscando trainer
          ↓
      Trainer asignado
```

### Trainer

```text
Panel trainer
     ↓
Solicitud recibida
     ↓
Aceptar / Rechazar
     ↓
Atender socio
     ↓
Finalizar atención
```

## Diseño Visual Previsto

La app seguirá una línea visual premium, deportiva y fluida.

La referencia inicial queda implementada con:

- encabezado superior con gradiente cálido de marca;
- zona inferior oscura;
- logo, texto principal y CTA en la primera vista;
- panel blanco de login que sube suavemente desde abajo al tocar el CTA;
- componentes con radios consistentes y animaciones suaves.

### Tokens Iniciales

```text
Ruby Dark      #8B0E16
Ruby Primary   #B31217
Red Accent     #D62828
Orange Glow    #F26A21
Soft Peach     #F4C6A6
Black          #121212
Off White      #F7F4EF
```

### Archivos del Design System

```text
lib/app/theme/
├── app_colors.dart
├── app_gradients.dart
├── app_motion.dart
├── app_radius.dart
├── app_spacing.dart
├── app_text_styles.dart
└── app_theme.dart
```

Uso recomendado:

- fondo principal oscuro;
- superficies en grises carbón;
- acciones principales en Ruby Primary;
- acentos y estados destacados en Orange Glow;
- texto principal en Off White;
- logo blanco sobre fondo oscuro.

El rubí y el naranja deben usarse como identidad y acento, no como fondo permanente en todas las vistas.

## Seguridad Prevista

Cuando exista autenticación real, la app deberá contemplar:

- HTTPS obligatorio;
- JWT o mecanismo equivalente;
- access token;
- refresh token;
- almacenamiento seguro de tokens;
- expiración de sesión;
- control de roles;
- validación real en backend.

Nunca se deben almacenar contraseñas directamente ni confiar en validaciones locales para permisos críticos.

## Ambientes Previstos

Configurar desde el inicio de la integración backend:

```text
development
staging
production
```

Cada ambiente debe tener:

- URL de API propia;
- configuración independiente;
- claves separadas;
- servicios externos separados cuando corresponda.

## Endpoints Esperados

El equipo backend deberá proporcionar documentación mediante OpenAPI o Swagger.

Endpoints iniciales posibles:

```text
POST /auth/login
POST /auth/refresh

GET /users/me

GET /membership
GET /membership/qr

GET /routines
GET /routines/:id

GET /progress

GET /notifications

POST /trainer/request
GET /trainer/request/:id
PATCH /trainer/request/:id
```

Los endpoints finales dependerán del contrato acordado con backend.

## Pendientes por Entregable

### Entregable 1: Base Técnica de la App

Objetivo: dejar de usar la plantilla demo y preparar una base ordenada para construir el producto.

Estado: base inicial completada.

Realizado:

- reemplazar la pantalla del contador;
- crear estructura inicial en `lib/app`, `lib/core` y `lib/features`;
- crear `app.dart` como punto principal de la aplicación;
- centralizar colores, gradientes, tema, radios, espaciado, motion y estilos de texto;
- definir nombre visible inicial de la app;
- revisar `applicationId`, `namespace` y configuración base de Android;
- actualizar la prueba inicial para validar que la app renderiza correctamente.
- crear vista inicial con CTA animado;
- crear panel inicial de login.

Criterio de entrega:

- la app compila;
- la pantalla inicial ya no muestra la demo de Flutter;
- existe una estructura base clara para seguir desarrollando.

### Entregable 2: Navegación y Estado Base

Objetivo: preparar el esqueleto de pantallas y rutas.

Estado: base inicial completada.

Realizado:

- agregar GoRouter;
- agregar Riverpod;
- definir rutas iniciales;
- crear pantallas placeholder para splash, login, recuperación de contraseña, home, membresía, rutinas, detalle de rutina, progreso, perfil, notificaciones, solicitud de trainer y estado de solicitud;
- preparar redirección básica según sesión activa;
- mantener pruebas básicas de renderizado.

Criterio de entrega:

- se puede navegar entre pantallas principales;
- las rutas existen aunque todavía usen datos mock;
- la app mantiene una estructura escalable.

### Entregable 3: Login Mock y Sesión Local

Objetivo: validar el flujo de entrada sin depender todavía del backend.

Estado: avance parcial.

Realizado:

- crear estado mock de sesión;
- agregar pantalla de recuperación de contraseña como placeholder;
- redirigir al home después del login mock;
- permitir cerrar sesión.

Pendientes:

- crear formulario con validación básica;
- definir reglas visuales finales para errores de formulario;
- conectar pruebas específicas de sesión cuando el flujo tenga más reglas.

Criterio de entrega:

- el usuario puede iniciar y cerrar sesión con datos simulados;
- las rutas protegidas quedan preparadas para autenticación real.

### Entregable 4: Home del Socio

Objetivo: crear la primera pantalla útil para el socio.

Pendientes:

- diseñar home con prioridad en entrenamiento de hoy;
- mostrar estado resumido de membresía;
- agregar accesos rápidos;
- agregar acceso a solicitar trainer;
- incluir estados mock para carga, vacío y error.

Criterio de entrega:

- el home comunica la propuesta principal de la app;
- el usuario entiende qué puede hacer al entrar.

### Entregable 5: Membresía y QR

Objetivo: construir el primer flujo funcional del MVP.

Pendientes:

- crear pantalla de membresía;
- mostrar estado de plan, vigencia y datos básicos;
- crear vista de QR mock;
- preparar contrato para endpoint de membresía;
- preparar contrato para endpoint de QR.

Criterio de entrega:

- el usuario puede entrar al home, abrir membresía y ver un QR de prueba.

### Entregable 6: Cliente HTTP y Ambientes

Objetivo: preparar la integración real con backend.

Pendientes:

- agregar Dio;
- crear configuración de ambientes;
- centralizar URL base;
- preparar interceptors;
- definir manejo de errores;
- documentar contrato esperado con backend;
- conectar login real cuando exista endpoint disponible.

Criterio de entrega:

- la app tiene una capa de API reutilizable;
- no hay URLs hardcodeadas dentro de widgets.

### Entregable 7: Rutinas, Progreso y Perfil

Objetivo: ampliar el valor principal para el socio.

Pendientes:

- crear listado de rutinas;
- crear detalle de rutina;
- crear detalle de ejercicio;
- crear vista de progreso;
- agregar gráficos cuando existan datos suficientes;
- crear perfil editable o de solo lectura según backend disponible.

Criterio de entrega:

- el socio puede consultar información relevante de entrenamiento y progreso.

### Entregable 8: Solicitud de Trainer

Objetivo: construir el flujo diferencial de asistencia.

Pendientes:

- crear pantalla de solicitud;
- crear estados de confirmación, búsqueda y asignación;
- crear vista para trainer;
- preparar aceptar, rechazar y finalizar atención;
- integrar SignalR cuando backend esté listo.

Criterio de entrega:

- el socio puede iniciar una solicitud;
- el flujo queda listo para actualizaciones en tiempo real.

### Entregable 9: Notificaciones, Caché y Pulido

Objetivo: convertir el MVP en una experiencia más completa.

Pendientes:

- integrar Firebase Cloud Messaging;
- configurar permisos de notificación;
- agregar caché local para datos frecuentes;
- optimizar imágenes y reconstrucciones;
- agregar animaciones puntuales;
- revisar accesibilidad.

Criterio de entrega:

- la app se siente estable, rápida y preparada para uso frecuente.

### Entregable 10: QA y Preparación de Release

Objetivo: preparar una versión instalable con confianza.

Pendientes:

- probar en dispositivo físico Android;
- probar en emuladores con distintas resoluciones;
- revisar configuración de release;
- configurar firma de Android;
- validar permisos;
- revisar textos, errores y estados vacíos;
- preparar checklist para iOS cuando exista entorno macOS.

Criterio de entrega:

- existe una build Android verificable;
- los flujos principales del MVP pasan QA básico.

## Entregables para Iniciar

Podemos iniciar con estos tres, en este orden:

1. **Entregable 1: Base Técnica de la App**. Es el mejor punto de partida porque elimina la demo de Flutter y nos deja una estructura limpia.
2. **Entregable 2: Navegación y Estado Base**. Permite crear el mapa completo de la app sin esperar backend.
3. **Entregable 3: Login Mock y Sesión Local**. Da el primer flujo real de producto y prepara autenticación futura.

Después de esos tres, el siguiente paso natural es el **Entregable 4: Home del Socio**, porque convierte la base técnica en una experiencia visible y útil.

## Orden Recomendado de Desarrollo

### Fase 1

1. Reemplazar la pantalla demo.
2. Crear estructura inicial del proyecto.
3. Configurar tema visual.
4. Configurar navegación.
5. Configurar gestión de estado.
6. Crear login con datos mock.

### Fase 2

1. Configurar cliente HTTP.
2. Conectar autenticación.
3. Crear home.
4. Crear membresía.
5. Crear flujo QR.

### Fase 3

1. Crear rutinas.
2. Crear progreso.
3. Crear perfil.
4. Crear notificaciones.

### Fase 4

1. Implementar solicitudes a trainer.
2. Integrar comunicación en tiempo real.
3. Integrar notificaciones push.

### Fase 5

1. Añadir caché local.
2. Implementar animaciones.
3. Optimizar rendimiento.
4. QA Android.
5. QA iOS.

## Primera Meta Funcional

La primera versión integrada debería permitir:

```text
Login
 ↓
Home
 ↓
Ver membresía
 ↓
Mostrar QR
 ↓
Solicitar trainer
 ↓
Recibir actualización de solicitud
```

No conviene intentar implementar todo el producto simultáneamente. La prioridad es lograr un flujo pequeño, verificable y estable.
