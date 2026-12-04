# Copyright-Guard AI - Archivos de aceptación Gherkin

## Contenido
La carpeta `features/` contiene 12 archivos `.feature`, uno por cada User Story funcional US01-US12 del informe del proyecto.

## Cómo abrirlos en Visual Studio Code
1. Descomprime `Copyright-Guard-AI-Gherkin.zip`.
2. Abre Visual Studio Code.
3. Selecciona **File > Open Folder** y elige la carpeta `Copyright-Guard-AI-Gherkin`.
4. Abre `features/` y selecciona cualquier archivo `.feature`.
5. Instala una extensión de resaltado Gherkin/Cucumber si deseas coloreado de sintaxis. El enunciado pide editar los `.feature` en Visual Studio Code.

## Convenciones
- Los archivos usan sintaxis Gherkin en español (`# language: es`).
- Cada archivo identifica la User Story y su objetivo.
- Los escenarios usan Dado/Cuando/Entonces.
- Se incorporan tablas de datos en escenarios que requieren entradas estructuradas.

## Relación de archivos e historias
| Archivo | User Story | Épica |
|---|---|---|
| us01_registrar_documento.feature | US01 | EP01 |
| us02_registrar_datos_obra.feature | US02 | EP01 |
| us03_generar_copia_individualizada.feature | US03 | EP01 |
| us04_registrar_distribucion.feature | US04 | EP01 |
| us05_consultar_historial_distribuciones.feature | US05 | EP01 |
| us06_cargar_evidencia_sospechosa.feature | US06 | EP02 |
| us07_analizar_evidencia_ia.feature | US07 | EP02 |
| us08_consultar_coincidencias_confianza.feature | US08 | EP02 |
| us09_crear_expediente_incidente.feature | US09 | EP03 |
| us10_actualizar_estado_incidente.feature | US10 | EP03 |
| us11_exportar_expediente_reporte.feature | US11 | EP03 |
| us12_gestionar_acciones_distribucion.feature | US12 | EP03 |

## Importante: requisito de historias no funcionales
El enunciado del Trabajo Final solicita pruebas para historias de dos épicas de core business y, además, cuatro historias de usuario no funcionales. Las 12 historias actuales del informe son funcionales. Por ello, este paquete cubre las 12 historias funcionales existentes, pero no inventa cuatro historias no funcionales ni las presenta como si ya estuvieran aprobadas en el backlog. Para cumplir íntegramente ese punto, el equipo debe definir e incorporar cuatro US no funcionales y después añadir sus archivos `.feature`.

## Git y GitHub
El enunciado también pide control de versiones con Git/GitHub y consignar en el informe la ruta real del repositorio. Este paquete no crea ni publica un repositorio remoto. Después de crear el repositorio en GitHub:
```bash
git init
git add .
git commit -m "Agregar escenarios Gherkin de US01 a US12"
git branch -M main
git remote add origin https://github.com/USUARIO/REPOSITORIO.git
git push -u origin main
```
Reemplaza `USUARIO/REPOSITORIO` por la URL real del repositorio creado por el equipo. No coloques una URL inventada en el informe.

## Nota de alcance
Los archivos especifican escenarios de aceptación. No representan evidencia de que el software esté implementado ni de que las pruebas hayan sido ejecutadas.
