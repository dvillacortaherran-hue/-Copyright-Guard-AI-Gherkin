# language: es
Característica: US13 - Rendimiento de las operaciones principales
  Como autor de contenido técnico educativo
  Quiero que las operaciones principales respondan dentro de tiempos definidos
  Para trabajar con mis documentos y evidencias sin demoras excesivas

  Esquema del escenario: Responder dentro del tiempo objetivo
    Dado que el autor ha iniciado sesión
    Y el sistema se encuentra dentro de las condiciones de carga establecidas
    Cuando el autor ejecuta la operación "<operacion>"
    Entonces el sistema completa la respuesta en un máximo de <tiempo_segundos> segundos para al menos el 95 por ciento de las solicitudes medidas

    Ejemplos:
      | operacion                         | tiempo_segundos |
      | consultar listado de documentos   | 3               |
      | consultar historial               | 3               |
      | guardar datos de una obra         | 3               |
      | consultar detalle de expediente   | 3               |

  Escenario: Informar el estado de un análisis que tarda más que una operación común
    Dado que el autor inicia un análisis de evidencia
    Cuando el procesamiento supera los 3 segundos
    Entonces el sistema mantiene visible el estado del proceso
    Y permite consultar el resultado cuando finalice
