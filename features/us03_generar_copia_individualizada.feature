# language: es
Característica: US03 - Generar copia individualizada con huella invisible
  Como autor de contenido técnico educativo
  Quiero generar una copia individualizada de mi PDF con una huella invisible
  Para rastrear su procedencia sin dificultar el uso legítimo del material

  Antecedentes:
    Dado que el autor ha iniciado sesión
    Y existe una obra registrada con sus datos obligatorios completos

  Escenario: Generar una copia con identificador único
    Dado que el autor solicita una copia para una distribución
      | obra_id | versión | destinatario             |
      | OB-001  | 1.0     | comprador@example.com    |
    Cuando solicita generar la copia individualizada
    Entonces el sistema crea una copia asociada a un identificador único

  Escenario: Descargar la copia generada
    Dado que el proceso de generación finalizó correctamente
    Cuando el autor solicita descargar la copia
    Entonces el sistema entrega un PDF individualizado
    Y registra el resultado de la generación

  Escenario: Abrir la copia con un lector PDF convencional
    Dado que la copia individualizada fue generada
    Cuando el destinatario la abre con un lector PDF convencional
    Entonces el documento puede visualizarse sin instalar un visor propietario
