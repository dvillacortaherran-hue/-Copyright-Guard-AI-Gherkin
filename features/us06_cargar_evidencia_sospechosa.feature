# language: es
Característica: US06 - Cargar archivo o evidencia sospechosa
  Como autor de contenido técnico educativo
  Quiero cargar un PDF, imagen o captura sospechosa
  Para iniciar el análisis de una posible filtración de mi contenido

  Antecedentes:
    Dado que el autor ha iniciado sesión

  Escenario: Cargar evidencia en formato admitido
    Dado que selecciona un archivo admitido y dentro de los límites configurados
      | nombre_archivo       | formato |
      | captura_filtracion.png | PNG   |
      | copia_sospechosa.pdf | PDF     |
    Cuando confirma la carga
    Entonces el sistema almacena la evidencia
    Y crea una solicitud de análisis identificable

  Escenario: Rechazar evidencia no admitida, dañada o demasiado grande
    Dado que selecciona un archivo que incumple las condiciones de carga
      | nombre_archivo | formato | estado   | motivo              |
      | archivo.exe    | EXE     | válido   | formato no admitido |
      | evidencia.pdf  | PDF     | dañado   | archivo dañado      |
    Cuando intenta cargarlo
    Entonces el sistema rechaza el archivo
    Y comunica la causa

  Escenario: Consultar la evidencia cargada
    Dado que la evidencia se cargó correctamente
    Cuando el autor consulta sus solicitudes de análisis
    Entonces el sistema muestra la evidencia con su identificador y estado inicial
