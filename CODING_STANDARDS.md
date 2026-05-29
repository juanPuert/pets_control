# Coding Standards

## Principios
- **Clean Code:** Legibilidad, funciones pequeñas, nombres descriptivos.
- **SOLID:** Aplicación rigurosa de principios.
- **Riverpod:** Uso exclusivo de Riverpod para la gestión de estado.
  - Usar `StateNotifierProvider` o `NotifierProvider` para lógica.
  - Evitar `ChangeNotifier` si es posible.

## Nomenclatura
- Archivos: `snake_case.dart`
- Clases: `PascalCase`
- Variables/Métodos: `camelCase`
