# language: es
Característica: US01 - Registrar documento PDF
  Como autor de contenido técnico educativo
  Quiero cargar un documento PDF en la plataforma
  Para iniciar su registro y protección con trazabilidad

  Antecedentes:
    Dado que el autor ha iniciado sesión en Copyright-Guard AI

  Escenario: Registrar un PDF válido
    Dado que dispone de un archivo PDF válido
      | nombre_archivo       | formato | tamano_mb |
      | manual_metodologia.pdf | PDF     | 4         |
    Cuando selecciona el archivo y confirma la carga
    Entonces el sistema almacena el documento
    Y muestra una confirmación con su identificador

  Escenario: Rechazar un archivo no admitido o demasiado grande
    Dado que selecciona un archivo que no cumple las condiciones permitidas
      | nombre_archivo | formato | tamano_mb | motivo                  |
      | imagen.png     | PNG     | 2         | formato no PDF          |
      | libro.pdf      | PDF     | 80        | supera el límite        |
    Cuando intenta cargar el archivo
    Entonces el sistema rechaza la operación
    Y informa el motivo sin registrar el archivo

  Escenario: Visualizar el documento registrado
    Dado que el documento se ha almacenado correctamente
    Cuando el autor consulta su listado de contenidos
    Entonces el sistema muestra el nombre, fecha de registro y estado del documento
