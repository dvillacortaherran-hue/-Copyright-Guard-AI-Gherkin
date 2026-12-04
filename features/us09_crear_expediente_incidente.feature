# language: es
Característica: US09 - Crear expediente de incidente
  Como autor de contenido técnico educativo
  Quiero reunir archivos, resultados y registros en un expediente
  Para documentar una posible filtración

  Antecedentes:
    Dado que el autor ha iniciado sesión
    Y existe un resultado de análisis disponible

  Escenario: Crear un expediente de incidente
    Dado que el autor decide abrir un incidente
      | análisis_id | evidencia_id |
      | AN-001      | EV-001       |
    Cuando confirma la creación del incidente
    Entonces el sistema crea un expediente con identificador único y estado inicial

  Escenario: Consultar el contenido del expediente
    Dado que el expediente fue creado
    Cuando el autor consulta su contenido
    Entonces el sistema muestra la evidencia, fecha, resultados y distribuciones candidatas relacionadas

  Escenario: Asociar nueva evidencia al expediente
    Dado que existe un expediente y nueva evidencia vinculada al mismo caso
    Cuando el autor confirma su asociación
    Entonces el sistema agrega la evidencia al expediente
    Y conserva su referencia
