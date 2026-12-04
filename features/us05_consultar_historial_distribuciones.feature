# language: es
Característica: US05 - Consultar historial de distribuciones
  Como autor de contenido técnico educativo
  Quiero consultar el historial de las copias distribuidas
  Para conocer qué versiones fueron entregadas, a quién y en qué fecha

  Antecedentes:
    Dado que el autor ha iniciado sesión

  Escenario: Mostrar las entregas disponibles
    Dado que existen entregas registradas
      | obra_id | versión | destinatario         | fecha       |
      | OB-001  | 1.0     | ana@example.com      | 2026-11-20  |
      | OB-002  | 2.1     | luis@example.com     | 2026-11-22  |
    Cuando el autor abre el historial de distribuciones
    Entonces el sistema muestra las entregas disponibles asociadas a sus obras

  Escenario: Consultar el detalle de una entrega
    Dado que el historial contiene una entrega registrada
    Cuando el autor revisa ese registro
    Entonces puede identificar la obra, versión, destinatario y fecha almacenados

  Escenario: Mostrar el historial vacío
    Dado que todavía no existen entregas registradas
    Cuando el autor abre el historial
    Entonces el sistema muestra un mensaje informativo
    Y ofrece la opción de iniciar una distribución
