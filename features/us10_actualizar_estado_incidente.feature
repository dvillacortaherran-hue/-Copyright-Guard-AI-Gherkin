# language: es
Característica: US10 - Consultar y actualizar estado del incidente
  Como autor de contenido técnico educativo
  Quiero consultar y actualizar el estado de un incidente
  Para dar seguimiento a su investigación y resolución

  Antecedentes:
    Dado que el autor ha iniciado sesión
    Y existe un expediente de incidente

  Escenario: Consultar el estado actual
    Dado que existe un expediente
    Cuando el autor abre su detalle
    Entonces el sistema muestra la información registrada y el estado actual

  Escenario: Actualizar el estado del incidente
    Dado que el expediente está disponible
      | estado_actual | estado_nuevo |
      | Abierto       | En revisión  |
    Cuando el autor selecciona un estado permitido y confirma la actualización
    Entonces el sistema guarda el nuevo estado
    Y registra la fecha y el usuario responsable

  Escenario: Consultar el historial de estados
    Dado que el estado del incidente ha cambiado
    Cuando el autor consulta el historial
    Entonces el sistema muestra los cambios realizados en orden cronológico
