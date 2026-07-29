# Pokédex Challenge

Aplicación iOS desarrollada como prueba técnica utilizando SwiftUI, Clean Architecture y MVVM.

## Características

- Listado de Pokémon consumiendo la PokéAPI.
- Pantalla de detalle con:
  - Imagen
  - Nombre
  - Número
  - Tipos
  - Altura
  - Peso
- Navegación mediante NavigationStack.
- Pull To Refresh.
- Paginación (Infinite Scroll).
- Manejo de estados:
  - Loading
  - Empty
  - Success
  - Error

---

## Arquitectura

El proyecto sigue los principios de **Clean Architecture** para mantener una separación clara de responsabilidades.

```
Presentation
│
├── Features
│   ├── PokemonList
│   └── PokemonDetail
│
Domain
│
├── Entities
├── Repository
└── UseCases
│
Data
│
├── DTO
├── Mapper
├── Repository
└── RemoteDataSource
│
Core
│
├── Dependency Injection
└── Utilities
```

### Patrones utilizados

- MVVM
- Repository Pattern
- Dependency Injection
- Mapper Pattern
- Use Cases
- async/await

---

## Tecnologías

- Swift 6.3.3
- SwiftUI
- Observation Framework
- URLSession
- Async/Await

---

## Estructura del proyecto

```
PokedexChallenge
│
├── Core
├── Domain
├── Data
├── Presentation
└── Resources
```

---

## Instalación

1. Clonar el repositorio.

```bash
git clone <repository-url>
```

2. Abrir:

```
PokedexChallenge.xcodeproj
```

3. Ejecutar con:

- Xcode 16+
- iOS 18+

---

## API

El proyecto utiliza:

https://pokeapi.co/

Listado:

```
GET /api/v2/pokemon
```

Detalle:

```
GET /api/v2/pokemon/{id}
```

---

## Decisiones técnicas

Se eligió **Clean Architecture** para desacoplar la lógica de negocio de la capa de presentación y facilitar la escalabilidad del proyecto.

La comunicación entre capas se realiza mediante protocolos para favorecer el desacoplamiento y permitir la creación de pruebas unitarias.

Se implementó un `AppContainer` como Composition Root para centralizar la creación e inyección de dependencias.

La transformación de DTOs a entidades de dominio se realiza mediante Mappers para evitar que la capa de presentación dependa directamente del modelo de la API.

---

## Funcionalidades implementadas

- ✅ Consumo de PokéAPI
- ✅ Listado de Pokémon
- ✅ Pantalla de detalle
- ✅ Navegación
- ✅ AsyncImage
- ✅ Pull To Refresh
- ✅ Infinite Scroll
- ✅ Clean Architecture
- ✅ MVVM
- ✅ Dependency Injection
- ✅ Repository Pattern
- ✅ Use Cases

---

## Mejoras futuras

Debido al tiempo disponible para la prueba técnica, quedaron identificadas las siguientes mejoras:

- Persistencia offline mediante SwiftData.
- Caché de imágenes.
- Pruebas unitarias para Repository, Use Cases y ViewModels.
- Mejora visual de los tipos de Pokémon (badges con colores).
- Skeleton Loading.
- Accesibilidad (VoiceOver y Dynamic Type).

---

## Autor

Genaro Velázquez Osorio