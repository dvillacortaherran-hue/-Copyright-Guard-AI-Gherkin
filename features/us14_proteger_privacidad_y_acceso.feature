# language: es
Característica: US14 - Protección de datos y control de acceso
  Como autor de contenido técnico educativo
  Quiero que mis documentos, datos y evidencias solo sean accesibles por usuarios autorizados
  Para preservar la confidencialidad de mi contenido y de la información de distribución

  Escenario: Impedir el acceso a un recurso de otro autor
    Dado que existe un documento asociado a un autor
    Y otro usuario intenta acceder al identificador de ese documento
    Cuando el sistema verifica los permisos de acceso
    Entonces deniega la solicitud
    Y no revela el contenido ni los metadatos privados del documento

  Escenario: Proteger la comunicación con la plataforma
    Dado que el autor accede a Copyright-Guard AI mediante una conexión web
    Cuando transmite credenciales, documentos o datos de distribución
    Entonces la comunicación se realiza mediante un canal cifrado HTTPS
    Y el sistema no transmite esos datos mediante una conexión HTTP sin cifrar

  Escenario: Registrar accesos y acciones sensibles
    Dado que el autor o un usuario autorizado consulta o modifica un expediente
    Cuando la operación se completa
    Entonces el sistema registra el usuario, la acción, el recurso y la fecha
    Y restringe la consulta de ese registro a perfiles autorizados
