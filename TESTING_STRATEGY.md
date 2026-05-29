# Estrategia de Testing

Aplicamos la pirámide de pruebas para garantizar la calidad del software.

## Tipos de pruebas
1. **Unit Tests (`test/unit`)**:
   - Capas: Domain, Application.
   - Herramientas: `test`, `mocktail`.
   - Objetivo: 100% de cobertura en lógica de negocio.

2. **Widget Tests (`test/widgets`)**:
   - Capa: Presentation.
   - Herramientas: `flutter_test`.
   - Objetivo: Probar UI y estados de componentes.

3. **Integration Tests (`test/integration`)**:
   - Capas: Infrastructure.
   - Herramientas: `integration_test`.
   - Objetivo: Probar flujos completos contra servicios reales o mockeados.
