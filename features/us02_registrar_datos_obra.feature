# language: es
Característica: US02 - Registrar datos de la obra
  Como autor de contenido técnico educativo
  Quiero asociar los datos de identificación a un PDF registrado
  Para reconocer correctamente la obra que distribuiré

  Antecedentes:
    Dado que el autor ha iniciado sesión
    Y existe un documento PDF registrado

  Escenario: Guardar los datos obligatorios de la obra
    Dado que el documento tiene los siguientes datos por registrar
      | campo          | valor                    |
      | título         | Manual de metodología    |
      | descripción    | Guía de investigación    |
      | versión        | 1.0                      |
      | identificador  | CGA-MET-001              |
    Cuando el autor completa los campos obligatorios y guarda
    Entonces el sistema valida la información
    Y la vincula al documento correspondiente

  Escenario: Impedir el registro de datos incompletos o no válidos
    Dado que uno o más campos contienen información incompleta
      | título                  | versión | identificador |
      |                         | 1.0     | CGA-MET-001   |
      | Manual de metodología  |         | CGA-MET-002   |
    Cuando el autor intenta guardar la información
    Entonces el sistema identifica los campos que debe corregir
    Y no confirma el registro

  Escenario: Consultar los datos guardados
    Dado que los datos de la obra se guardaron correctamente
    Cuando el autor consulta el detalle del documento
    Entonces el sistema muestra el título, descripción, versión y datos de identificación
