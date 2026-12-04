# language: es
Característica: US08 - Consultar coincidencias y nivel de confianza
  Como autor de contenido técnico educativo
  Quiero revisar las distribuciones candidatas, el nivel de confianza y las evidencias
  Para evaluar el posible origen de una filtración

  Antecedentes:
    Dado que el autor ha iniciado sesión
    Y existe un análisis finalizado

  Escenario: Mostrar las distribuciones candidatas
    Dado que el análisis obtuvo el siguiente resultado
      | análisis_id | distribución_candidata | confianza |
      | AN-001      | DIST-014                | 87 %      |
    Cuando el autor abre los resultados
    Entonces el sistema presenta las distribuciones candidatas identificadas

  Escenario: Consultar el detalle de una candidata
    Dado que el análisis presenta una o más candidatas
    Cuando el autor consulta el detalle de una candidata
    Entonces el sistema muestra el nivel de confianza y los elementos de evidencia disponibles

  Escenario: Aclarar el alcance del resultado
    Dado que el autor visualiza los resultados del análisis
    Cuando revisa la conclusión presentada
    Entonces el sistema indica que las coincidencias son indicios para revisión humana
    Y aclara que no determinan automáticamente la culpabilidad
