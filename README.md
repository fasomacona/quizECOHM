# Concurso en vivo CONAMAT (modo sincronizado)

Tipo **Kahoot**: el profesor lanza cada pregunta y **todos los alumnos contestan la misma** a la vez.

## Flujo en clase
1. Profesor crea sala → comparte código de 6 letras.
2. Alumnos entran con nombre, grupo y código → pantalla de espera.
3. Profesor pulsa **«Lanzar pregunta N»**.
4. En todos los dispositivos aparece la **misma pregunta** con reloj (25 s).
5. Profesor ve en vivo cuántos acertaron / fallaron.
6. **Cerrar / revelar** → muestra respuesta correcta en el panel.
7. **Lanzar pregunta siguiente** · al final **Terminar concurso**.

## Archivos
- `index.html` · `alumno.html` · `profesor.html`
- `questions.js` (50 preguntas) · `config.js` · `styles.css`
- `SETUP.sql` ← **ejecutar de nuevo** (añade columnas `phase`, `current_q`, `question_ends_at`)

## Setup
1. Supabase → SQL Editor → pega y ejecuta `SETUP.sql`.
2. PIN profesor en `config.js` (`TEACHER_PIN`).
3. Sube la carpeta a GitHub Pages.

## Controles del profesor
| Botón | Acción |
|-------|--------|
| Lanzar pregunta N | Inicia la misma pregunta para todos |
| Cerrar / revelar | Termina el tiempo y muestra resultados |
| Volver a espera | Pantalla de lobby entre preguntas |
| Terminar concurso | Cierra la sala |

Prof. Fabián Soberanes Martín · CONAMAT
