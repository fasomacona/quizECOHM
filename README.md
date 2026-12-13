# Quiz en vivo CONAMAT · Matemáticas

Juego tipo Kahoot listo para subir a **GitHub Pages**.

## Características
- **50 preguntas** (trigonometría, cuerpos, sucesiones, espacial, razonamiento)
- Registro de **todos los alumnos** (nombre + grupo + código de sala)
- Cada pregunta **contra reloj** (30 s) con puntuación por velocidad
- **Panel del profesor** en vivo:
  - Ranking (puntos, aciertos, errores, avance)
  - Por cada pregunta: número de correctas e incorrectas
- Actualización automática cada 4 segundos

## Archivos
| Archivo | Uso |
|---------|-----|
| `index.html` | Inicio (alumno / profesor) |
| `alumno.html` | Registro y quiz del estudiante |
| `profesor.html` | Crear sala + panel en vivo |
| `questions.js` | Banco de 50 preguntas |
| `config.js` | Supabase + PIN + tiempos |
| `SETUP.sql` | Tablas en Supabase |
| `styles.css` | Estilos |

## Configuración (una vez)

### 1. Supabase
1. Entra a tu proyecto Supabase.
2. Abre **SQL Editor** y ejecuta todo el contenido de `SETUP.sql`.
3. En `config.js` ya están la URL y la clave anónima del proyecto usado en clase.
   Si usas otro proyecto, cámbialos.

### 2. PIN del profesor
En `config.js`:
```js
TEACHER_PIN: 'conamat11'
```
Cámbialo antes de compartir con alumnos.

### 3. GitHub Pages
1. Crea un repositorio nuevo.
2. Sube **todos** los archivos de esta carpeta a la raíz.
3. Settings → Pages → Deploy from branch `main` / carpeta `/`.
4. Abre la URL de Pages.

## Uso en clase
1. Profesor abre `profesor.html` → PIN → **Crear sala**.
2. Comparte el código de 6 caracteres.
3. Alumnos abren `alumno.html` → código + nombre + grupo → jugar.
4. El panel se actualiza solo: ranking y estadísticas por pregunta.

## Puntuación
- Acierto: entre **100 y 1000 puntos** según el tiempo restante.
- Error o tiempo agotado: **0 puntos** y cuenta como incorrecta.

## Autor
Prof. Fabián Soberanes Martín · CONAMAT
