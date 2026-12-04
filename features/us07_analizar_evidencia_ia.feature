# language: es
Característica: US07 - Analizar evidencia mediante IA
  Como autor de contenido técnico educativo
  Quiero que el sistema analice la evidencia y la compare con las huellas registradas
  Para identificar posibles coincidencias

  Antecedentes:
    Dado que el autor ha iniciado sesión
    Y existe evidencia válida cargada

  Escenario: Ejecutar el análisis de una evidencia
    Dado que existe una evidencia pendiente de análisis
      | evidencia_id | estado     |
      | EV-001       | pendiente  |
    Cuando el autor inicia el análisis
    Entonces el sistema compara la evidencia con los registros de distribución disponibles

  Escenario: Guardar el resultado del análisis
    Dado que el análisis se ejecutó
    Cuando el proceso finaliza
    Entonces el sistema guarda el resultado, la fecha y la referencia a la evidencia analizada

  Escenario: Informar que no existe coincidencia concluyente
    Dado que el análisis no encuentra una coincidencia suficiente
    Cuando el sistema presenta el resultado
    Entonces informa que no se obtuvo una coincidencia concluyente
    Y no atribuye un origen
