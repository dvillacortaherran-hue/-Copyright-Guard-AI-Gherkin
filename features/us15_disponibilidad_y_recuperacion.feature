# language: es
Característica: US15 - Disponibilidad y recuperación del servicio
  Como autor de contenido técnico educativo
  Quiero disponer de la plataforma y recuperar mis registros ante una interrupción
  Para mantener la continuidad de la gestión de mis obras y distribuciones

  Escenario: Mantener la disponibilidad mensual objetivo
    Dado que la plataforma se encuentra en operación durante un mes calendario
    Cuando se mide la disponibilidad del servicio excluyendo mantenimientos programados comunicados
    Entonces la disponibilidad mensual es igual o superior al 99.5 por ciento

  Escenario: Recuperar el servicio después de una interrupción
    Dado que ocurre una interrupción que afecta la disponibilidad de la plataforma
    Cuando se activa el procedimiento de recuperación
    Entonces el servicio se restablece en un máximo de 4 horas
    Y se recuperan los registros confirmados con una pérdida máxima de datos de 1 hora

  Escenario: Informar una interrupción temporal
    Dado que una operación no puede completarse por una interrupción del servicio
    Cuando el autor intenta realizarla
    Entonces el sistema informa que el servicio no está disponible temporalmente
    Y evita mostrar la operación como completada
