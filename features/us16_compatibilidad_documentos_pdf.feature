# language: es
Característica: US16 - Compatibilidad de documentos PDF generados
  Como autor de contenido técnico educativo
  Quiero que las copias individualizadas puedan abrirse en lectores PDF convencionales
  Para que los compradores consulten el material sin instalar software propietario

  Esquema del escenario: Abrir una copia en un lector PDF convencional
    Dado que el sistema generó correctamente una copia individualizada en formato PDF
    Cuando el destinatario abre el archivo con "<lector>"
    Entonces el documento se visualiza sin solicitar complementos propietarios
    Y todas las páginas conservan su contenido y orden

    Ejemplos:
      | lector                    |
      | Adobe Acrobat Reader      |
      | Google Chrome PDF Viewer  |
      | Microsoft Edge PDF Viewer |

  Escenario: Mantener la integridad visual de la copia
    Dado que una copia individualizada contiene texto, imágenes y varias páginas
    Cuando se abre en los lectores PDF de la matriz de compatibilidad
    Entonces el texto y las imágenes permanecen visibles
    Y el número y orden de páginas coinciden con el documento generado
