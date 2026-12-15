# Lumen · Prototipo para pruebas con alumnos

Esta es una copia independiente y cerrada para pruebas de usabilidad con chicos de 6 a 9 años. No modifica ni usa datos de la versión original.

## Qué incluye

- Recorrido único: bienvenida → Matemáticas nivel 0 → siete ejercicios → resumen → cierre.
- Operaciones fijas, en orden: `1 + 2`, `2 + 3`, `4 + 2`, `3 + 5`, `5 + 5`, `2 × 3`, `2 × 4`.
- Consigna visible y automática: **“Mostrá con los dedos de tus manos el resultado de la cuenta”**.
- Botón para repetir la consigna; no valida una respuesta hasta que termina el audio.
- Reconocimiento local de hasta dos manos y diez dedos con MediaPipe. La cámara se procesa en el navegador: no se capturan ni guardan fotos, videos ni audio.
- Validación cuando el mismo número de dedos se mantiene aproximadamente un segundo. Las respuestas incorrectas permiten reintentar.
- Registro local anónimo y exportación JSON/CSV mediante controles discretos para la persona investigadora.
- Al terminar, un resumen visual muestra estimaciones de atención, momentos de distracción e involucramiento, junto con el desempeño real. Se calcula únicamente durante la sesión y no se incorpora a las exportaciones.

No incluye lectura, otras materias, micrófono, análisis de emociones, diagnósticos, métricas de rendimiento para el alumno ni acceso a la vista docente.

## Cómo iniciarlo en Windows

1. Confirmá que el equipo tiene **Python 3**, Chrome o Edge y acceso a Internet la primera vez (se descarga el modelo de reconocimiento de manos).
2. Hacé doble clic en `INICIAR_PRUEBA.bat`.
3. Permití la cámara cuando el navegador lo solicite y marcá el aviso de uso de cámara.
4. La ventana negra es el servidor local: debe permanecer abierta durante la sesión. Cerrala al terminar el día de pruebas.

También se puede abrir `http://localhost:8010/index.html` si el servidor ya está ejecutándose.

## Uso durante la prueba

- El alumno solo ve el recorrido infantil. La respuesta se realiza mostrando dedos frente a la cámara. La interfaz avisa cuándo detecta una o dos manos.
- Para volver a oír la consigna, usar el botón **“Escuchar otra vez”**. La voz intenta elegir una voz española/argentina instalada en el navegador y usa un aviso sonoro local si la síntesis falla; el texto permanece visible siempre.
- No se pide ni se usa el micrófono.
- Los controles del investigador se abren con el pequeño botón `⚙` de la esquina inferior derecha. Permiten nueva sesión, reinicio, salto, finalización anticipada, registrar ayuda y exportar datos.

## Datos y privacidad

Cada sesión obtiene un identificador aleatorio no vinculado a la identidad del participante. El registro contiene tiempos, intentos, números detectados, repeticiones de consigna, ejercicios completados, interrupciones y ayudas anotadas. Se mantiene solo en la pestaña hasta su exportación; no se usa `localStorage` ni se envía información a un servidor.

## Resolución de problemas

- **No aparece la cámara:** verificá que Chrome/Edge tenga permiso de cámara y que otra aplicación no la esté usando. Recargá e intentá nuevamente.
- **No detecta las manos o no aparece el resumen estimado:** usá buena luz, mostrálas completas y mantené el rostro frente a la cámara. Los modelos requieren Internet para descargarse; una vez disponibles, el análisis ocurre localmente. Si no se ven suficientes momentos del rostro, el resumen lo indicará sin inventar resultados.
- **No hay voz:** revisá el volumen y que haya una voz española del sistema/navegador. La consigna escrita sigue disponible y el botón de repetición funciona con el aviso alternativo.
- **El `.bat` indica que falta Python:** instalá Python 3 y, durante la instalación, elegí “Add Python to PATH”.

## Límites conocidos

La detección depende del navegador, la cámara, la iluminación y la descarga inicial de MediaPipe. La estabilidad de un segundo está implementada, pero debe validarse con las cámaras concretas de las sesiones. El fallback audible local es un tono de aviso: no sustituye una voz humana grabada; para contar con una locución local idéntica sin síntesis se debe incorporar una grabación con licencia y reemplazarlo antes del estudio.
