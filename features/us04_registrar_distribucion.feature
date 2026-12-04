# language: es
Característica: US04 - Registrar una distribución o entrega
  Como autor de contenido técnico educativo
  Quiero registrar cada entrega de una copia individualizada con los datos del destinatario
  Para mantener la trazabilidad de la distribución

  Antecedentes:
    Dado que el autor ha iniciado sesión
    Y existe una copia individualizada disponible

  Escenario: Registrar una entrega completa
    Dado que el autor proporciona los datos de la entrega
      | obra_id | versión | copia_id | destinatario          | fecha       |
      | OB-001  | 1.0     | CP-001   | cliente@example.com   | 2026-12-03  |
    Cuando confirma el registro de la entrega
    Entonces el sistema guarda la relación entre obra, versión, copia, destinatario y fecha

  Escenario: Consultar la entrega registrada
    Dado que la entrega se registró correctamente
    Cuando el autor consulta el historial de distribuciones
    Entonces el sistema muestra la nueva entrega con sus datos asociados

  Escenario: Rechazar una entrega incompleta
    Dado que faltan datos obligatorios de la entrega
      | obra_id | copia_id | destinatario | fecha       |
      | OB-001  | CP-001   |              | 2026-12-03  |
    Cuando el autor intenta confirmar la entrega
    Entonces el sistema solicita completar la información
    Y no registra la distribución
