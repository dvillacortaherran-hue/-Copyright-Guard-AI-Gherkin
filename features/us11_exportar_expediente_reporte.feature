# language: es
Característica: US11 - Exportar expediente o reporte de evidencia
  Como autor de contenido técnico educativo
  Quiero exportar un reporte del incidente con sus datos y evidencias
  Para utilizarlo en acciones de seguimiento o reclamo

  Antecedentes:
    Dado que el autor ha iniciado sesión
    Y existe un expediente de incidente

  Escenario: Exportar un expediente completo
    Dado que el expediente contiene la información mínima requerida
      | incidente_id | evidencia | resultados | fechas |
      | INC-001      | sí        | sí         | sí     |
    Cuando el autor solicita exportarlo
    Entonces el sistema genera un reporte descargable en el formato disponible

  Escenario: Consultar el reporte generado
    Dado que el reporte fue generado
    Cuando el autor lo abre
    Entonces puede consultar los datos del incidente, fechas, resultados y referencias a las evidencias

  Escenario: Impedir la exportación de un expediente incompleto
    Dado que el expediente no contiene la información mínima requerida
      | incidente_id | evidencia | resultados |
      | INC-002      | sí        | no         |
    Cuando el autor solicita la exportación
    Entonces el sistema informa qué datos faltan
    Y no genera un reporte incompleto
