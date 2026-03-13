# Planillas Pro – Resumen de arquitectura (Clean Architecture)

Documento sencillo para exponer dónde está el código y cómo está organizado.

---

## 1. Estructura de carpetas (`lib/`)

```
lib/
├── main.dart                    ← Punto de entrada (inicia la app)
├── app.dart                     ← Configuración global: tema, rutas, BLoC
│
├── core/                        ← Código compartido por toda la app
│   ├── theme/
│   │   └── app_theme.dart       ← Colores, tema, gradientes
│   ├── usecases/
│   │   └── usecase.dart         ← Contrato base de casos de uso
│   └── utils/
│       ├── platform_check.dart      ← ¿Es Android? (import condicional)
│       ├── platform_check_io.dart    ← Implementación con dart:io
│       └── platform_check_stub.dart ← Para web (sin dart:io)
│
├── features/
│   ├── auth/                        ← Módulo de autenticación (demo)
│   │   └── presentation/
│   │       └── pages/
│   │           └── login_page.dart  ← Pantalla de login
│   │
│   └── planillas/                   ← Módulo de planillas (núcleo)
│       ├── domain/                  ← Reglas de negocio (sin Flutter)
│       ├── data/                    ← Fuentes de datos e implementaciones
│       └── presentation/            ← UI, BLoC, pantallas
```

---

## 2. Capas por módulo (ejemplo: planillas)

Cada **feature** sigue 3 capas: **domain** → **data** → **presentation**.

### 2.1 Domain (qué hace la app, sin depender de Flutter ni BD)

| Archivo | Qué hace |
|--------|----------|
| `domain/entities/planilla.dart` | Define **Planilla** y **MaterialItem** (tipos de negocio). |
| `domain/repositories/planillas_repository.dart` | **Contrato**: “la app puede obtener, guardar y eliminar planillas”. |
| `domain/usecases/get_planillas.dart` | Caso de uso: “obtener lista de planillas”. |
| `domain/usecases/save_planilla.dart` | Caso de uso: “guardar una planilla”. |
| `domain/usecases/delete_planilla.dart` | Caso de uso: “eliminar una planilla por id”. |

- **Entidades**: datos que representan el negocio (id, cliente, materiales, total, etc.).
- **Repositorio (contrato)**: interfaz; no dice *cómo* se guarda, solo *qué* se puede hacer.
- **Casos de uso**: cada uno hace una acción (get, save, delete) usando el repositorio.

### 2.2 Data (dónde y cómo se guarda)

| Archivo | Qué hace |
|--------|----------|
| `data/datasources/planillas_local_data_source.dart` | Lee/escribe planillas en **SharedPreferences** (JSON). |
| `data/repositories/planillas_repository_impl.dart` | **Implementación** del contrato del domain: usa el datasource y convierte a entidades. |

- **DataSource**: acceso real al almacenamiento (aquí: local en el dispositivo).
- **Repository impl**: cumple el contrato del domain y oculta los detalles (JSON, claves, etc.).

### 2.3 Presentation (pantallas y estado)

| Archivo | Qué hace |
|--------|----------|
| `presentation/bloc/planillas_event.dart` | Eventos: CargarPlanillas, GuardarPlanilla, EliminarPlanilla. |
| `presentation/bloc/planillas_state.dart` | Estado: lista de planillas y si está cargando. |
| `presentation/bloc/planillas_bloc.dart` | Recibe eventos, llama casos de uso, emite nuevo estado. |
| `presentation/pages/home_page.dart` | Pantalla principal con pestañas (Nueva, Mis Planillas, Combinadas, Calendario). |
| `presentation/pages/generator_page.dart` | Pantalla para crear planillas (datos obra, materiales, resumen, guardar). |
| `presentation/pages/mis_planillas_page.dart` | Lista de planillas guardadas + exportar PDF + eliminar. |
| `presentation/pages/planillas_combinadas_page.dart` | Pantalla “Planillas combinadas” (por ahora vacía). |

- **BLoC**: recibe acciones del usuario (eventos), usa los casos de uso y actualiza el estado; la UI solo lee el estado y envía eventos.

---

## 3. Flujo de datos (ejemplo: guardar planilla)

```
Usuario toca "Guardar Planilla"
        ↓
GeneratorPage (UI) → context.read<PlanillasBloc>().add(GuardarPlanillaEvent(planilla))
        ↓
PlanillasBloc → SavePlanilla (caso de uso) → PlanillasRepository (contrato)
        ↓
PlanillasRepositoryImpl (data) → PlanillasLocalDataSource → SharedPreferences
        ↓
Bloc emite nuevo estado → MisPlanillasPage se actualiza con la nueva lista
```

- **UI** no habla con BD ni con archivos; solo con el **BLoC**.
- **BLoC** usa **casos de uso**; casos de uso usan el **repositorio**.
- **Repositorio** (en data) usa el **datasource** para leer/escribir.

---

## 4. Dónde está cada “tipo” de código

| Si buscas… | Está en… |
|------------|-----------|
| Colores, tema, gradientes | `core/theme/app_theme.dart` |
| Definición de Planilla y materiales | `features/planillas/domain/entities/planilla.dart` |
| Contrato “guardar/obtener/eliminar planillas” | `features/planillas/domain/repositories/planillas_repository.dart` |
| Lógica “obtener / guardar / eliminar” (casos de uso) | `features/planillas/domain/usecases/*.dart` |
| Guardado real (SharedPreferences, JSON) | `features/planillas/data/datasources/planillas_local_data_source.dart` |
| Implementación del repositorio | `features/planillas/data/repositories/planillas_repository_impl.dart` |
| Eventos y estado de planillas | `features/planillas/presentation/bloc/planillas_*.dart` |
| Pantallas (login, home, generador, listado, combinadas) | `features/auth/.../login_page.dart` y `features/planillas/presentation/pages/*.dart` |
| Inicio de la app, rutas y BLoC global | `main.dart` y `app.dart` |

---

## 5. Diagrama sencillo de capas

```
                    ┌─────────────────────────────────────┐
                    │           PRESENTATION              │
                    │  (BLoC, páginas, widgets)           │
                    │  home_page, generator_page,          │
                    │  mis_planillas_page, login_page      │
                    └─────────────────┬───────────────────┘
                                      │ usa
                                      ▼
                    ┌─────────────────────────────────────┐
                    │             DOMAIN                   │
                    │  (entidades, repositorio contrato,   │
                    │   casos de uso: get/save/delete)     │
                    └─────────────────┬───────────────────┘
                                      │ implementado por
                                      ▼
                    ┌─────────────────────────────────────┐
                    │               DATA                   │
                    │  (datasource SharedPreferences,      │
                    │   repository_impl)                  │
                    └─────────────────────────────────────┘
```

---

## 6. Cómo exponerlo en pocas frases

- **Clean Architecture**: la app está dividida en **domain** (reglas de negocio), **data** (almacenamiento) y **presentation** (pantallas y estado con BLoC).
- **Domain** no depende de Flutter ni de cómo se guardan los datos; solo define entidades y contratos (repositorio) y casos de uso.
- **Data** implementa ese contrato (aquí con SharedPreferences) y traduce entre JSON y entidades.
- **Presentation** usa BLoC para reaccionar a la interacción del usuario, llama a los casos de uso y actualiza la UI según el estado.

Con este documento puedes explicar dónde está cada parte del código y cómo se relacionan las capas.
