# Arquitectura del Proyecto

Este proyecto utiliza **Arquitectura Hexagonal** (también conocida como Puertos y Adaptadores) para mantener el código desacoplado y testeable.

## Capas

1. **Domain (`lib/domain`)**:
   - Entidades de negocio.
   - Interfaces (puertos) para repositorios y servicios.
   - Lógica de dominio pura (sin dependencias externas).

2. **Application (`lib/application`)**:
   - Casos de uso (Use Cases).
   - Orquestación de la lógica de negocio usando los puertos del dominio.

3. **Infrastructure (`lib/infrastructure`)**:
   - Implementación de los repositorios definidos en el dominio (ej: APIs, Firestore).
   - Adaptadores externos.

4. **Presentation (`lib/presentation`)**:
   - Widgets de Flutter.
   - Gestión de estado con **Riverpod**.
   - Conexión con la capa de aplicación.
