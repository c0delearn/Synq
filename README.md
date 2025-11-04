# SynqApp

## Descripción

**Synq** es una aplicación Flutter que permite buscar canciones, ver sus letras y marcar canciones
como favoritas. La app integra un sistema de navegación simple con barra inferior (
`BottomNavigationBar`) y dos pantallas principales: **Home** y **Favorites**.

## API

* Utiliza la **API pública LRCLIB** para obtener letras de canciones.
* Funcionalidades principales de la API:

    * `GET /api/search` → Buscar canciones por nombre, artista o álbum.
    * `GET /api/get` → Obtener letra sincronizada (con tiempos) de una canción.
* No requiere autenticación ni clave de API.

Referencia: [LRCLIB API Documentation](https://lrclib.net/)

## Pantallas

1. **HomeScreen**

    * Cuadro de búsqueda para encontrar canciones.
    * Lista de resultados con icono de corazón para marcar favoritos.
    * Conecta con la API a través de `LrcApiService`.

2. **FavouriteScreen**

    * Muestra las canciones marcadas como favoritas.
    * Accede a la lista global de favoritos (`Favorites.songs`).

## Estado de Favoritos

* Implementado con **lista global estática** (`Favorites`) para que todas las pantallas puedan
  acceder y modificar favoritos.
* Simple y directo, funciona mientras la app esté abierta.

```dart
class Favorites {
  static final List<SongLyrics> songs = [];

  static void toggleFavorite(SongLyrics song) {
    ...
  }
}
```

## Navegación

* `BottomNavigationBar` común a todas las pantallas para cambiar entre Home y Favorites.
* Router central en `synq_app.dart` usando `MaterialApp.router`.
