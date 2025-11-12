# Tarea 5 – Árboles de decisión

## Enunciado del curso
- Aplicar un algoritmo de árboles de decisión sobre el conjunto trabajado en la sesión 6 (`https://datos.ine.gob.gt/dataset/violencia-intrafamiliar/resource/73875737-52c9-41b3-accf-37b44e534bec`).
- Seleccionar una variable objetivo interesante.
- Generar una predicción y explicar el resultado.
- Entregar un documento que incluya la explicación de la predicción y un enlace al repositorio con el código. Se descartan los árboles usados previamente en la sesión.

## Archivos del repositorio
- `homew5.R`: Script final de la tarea. Contiene la definición de modelos, las visualizaciones y los escenarios de predicción que se describen abajo.
- `rpartTarea5.Rmd`: Cuaderno utilizado en clase para experimentar con otras variantes del árbol (no se utilizan en la entrega, pero se incluye para comprobar que la tarea se resolvió con un enfoque diferente).

## Flujo de trabajo
1. **Carga de datos.** Se usa `readxl::read_excel` para importar `base-de-datos-violencia-intrafamiliar-ano-2024_v3.xlsx`, el archivo provisto por el curso.
2. **Dependencias.** El script instala y carga `rpart` y `rpart.plot`, librerías empleadas para construir y visualizar árboles de clasificación.
3. **Modelado.** Se plantean dos árboles que responden a preguntas distintas sobre el fenómeno de la violencia intrafamiliar:
   - `tree`: predice el estado civil de la víctima (`VIC_EST_CIV`) a partir de atributos del agresor y la víctima.
   - `tree2`: predice la ley aplicable al caso (`LEY_APLICABLE`) utilizando únicamente información del agresor. Este modelo es el que se usa para cumplir el requisito principal de la tarea.
4. **Visualización.** Cada modelo se grafica con `rpart.plot` para facilitar la interpretación de reglas.
5. **Predicciones de ejemplo.** Se evalúan varios perfiles de agresores/víctimas para ilustrar cómo el modelo asigna probabilidades y clases finales.

## Modelos desarrollados
- **Árbol 1 (`tree`) – Estado civil de la víctima.** Se utiliza información combinada, incluyendo el estado civil y grupo étnico tanto de la víctima como del agresor. Este árbol funciona como análisis exploratorio y contrasta con las actividades vistas en clase.
- **Árbol 2 (`tree2`) – Ley aplicable.** Constituye la entrega oficial. Al enfocarse en `LEY_APLICABLE` se aborda una pregunta de política pública: qué normativa se recomienda según el perfil del agresor. Se utilizó el modo de clasificación (`method = "class"`) para obtener probabilidades por categoría y la clase más probable.
- **Árbol 3 (`tree3`) – Relación víctima/agresor.** Marcado en el script como “for fun only”; sirve para documentar experimentos adicionales, pero no se usó para responder al enunciado.

## Ejemplos de predicción
Después de entrenar `tree2`, el script crea varios data frames (`person`, `person1`, …) que representan perfiles hipotéticos. Con `predict(tree2, perfil, type = "prob")` se obtienen las probabilidades de cada ley aplicable; con `type = "class"` se obtiene la recomendación final. Estos resultados deben documentarse en el informe entregado al curso, complementando las gráficas generadas.

## Reproducción
1. Abrir R o RStudio y establecer el directorio de trabajo en `Tarea5`.
2. Instalar los paquetes faltantes (la primera vez) y cargar las librerías.
3. Ejecutar `homew5.R` completo para generar los árboles y las predicciones.
4. Revisar los plots en la ventana gráfica y los objetos `result`, `result1`, etc., para interpretar la recomendación del modelo.

> Nota: las líneas de instalación (`install.packages`) pueden comentarse tras la primera ejecución para evitar reinstalaciones innecesarias.

## Evidencia de cumplimiento
La inclusión del cuaderno `rpartTarea5.Rmd` sirve como comparación directa con los árboles usados en clase; de esta manera se muestra que el script final (`homew5.R`) produce un árbol distinto al de la sesión 6, cumpliendo con la restricción del enunciado.

