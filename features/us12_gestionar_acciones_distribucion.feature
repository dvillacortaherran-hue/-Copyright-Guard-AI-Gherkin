# language: es
Característica: US12 - Gestionar acciones sobre una distribución
  Como autor de contenido técnico educativo
  Quiero gestionar acciones disponibles sobre enlaces o accesos asociados a un incidente
  Para reducir la exposición futura de mi contenido

  Antecedentes:
    Dado que el autor ha iniciado sesión
    Y existe un incidente vinculado a una distribución

  Escenario: Solicitar confirmación antes de ejecutar una acción
    Dado que la distribución es administrada por la plataforma
      | distribución_id | acción disponible |
      | DIST-014        | revocar acceso     |
    Cuando el autor selecciona la acción
    Entonces el sistema presenta el alcance de la acción
    Y solicita confirmación antes de ejecutarla

  Escenario: Ejecutar una acción confirmada
    Dado que el autor confirmó una acción permitida
    Y la integración correspondiente está disponible
    Cuando el sistema ejecuta correctamente la acción
    Entonces registra la acción, la fecha y la distribución afectada

  Escenario: No ejecutar una acción sin confirmación o integración
    Dado que el autor no confirma la acción o la distribución no puede gestionarse desde la plataforma
    Cuando intenta continuar
    Entonces el sistema no ejecuta cambios
    Y comunica la condición
