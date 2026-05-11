# Pura Vida Local

Guía mochilera para la costa caribeña de Costa Rica.

## Estructura del proyecto

```
lib/
├── main.dart              # Punto de entrada de la app
├── models/
│   └── models.dart        # Modelos de datos (Destination, TravelTip)
├── screens/
│   ├── splash_page.dart   # Pantalla de bienvenida
│   ├── home_page.dart     # Pantalla principal con navegación
│   ├── explore_page.dart  # Lista de destinos
│   ├── map_page.dart      # Mapa (próximamente)
│   └── tips_page.dart     # Consejos para mochileros
└── widgets/
    └── theme.dart         # Tema y colores de la app
```

## Colores

- **Verde primario**: `#2E7D32`
- **Amarillo acento**: `#F9A825`
- **Blanco**: `#FFFFFF`

## Características

- ✅ Splash screen con tema tropical/caribeño
- ✅ Navegación inferior con 3 pestañas
- ✅ Explorar: Lista de destinos con tarjetas
- ✅ Mapa: Placeholder "próximamente"
- ✅ Consejos: Tips para mochileros
- ✅ Diseño responsive para móviles
- ✅ UI en español

## Requisitos técnicos

- Flutter 3.x
- Dart null safety
- Material Design 3

## Cómo ejecutar

```bash
cd puravida_local
flutter pub get
flutter run
```
