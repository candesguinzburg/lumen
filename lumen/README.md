# Lumen · Prototipos

Proyecto de Diseño Interactivo: un modelo de educación del año 2060, inspirado en Montessori, con lentes inteligentes para el alumno y para el docente.

Equipo: Cande Guinzburg, Germán, Iñaki y Trinidad.

| Carpeta | Qué es |
| --- | --- |
| `alumno/` | Lentes del alumno (6 a 9 años): asistente de voz, lectura y matemáticas, estado con la cámara. |
| `docentes/` | Lente del docente: la clase de un vistazo y el detalle de cada alumno cuando lo pide. |
| `alumno-test/` | Versión del alumno que se usó en el test de usabilidad (juego de Números con conteo de dedos, de Germán), iterada según los resultados. |
| `test-usabilidad/` | Versión guionada del prototipo docente para los dos tests de usabilidad. |
| `index.html` | Portada con acceso a los cuatro. |

## Cómo abrirlo

- **Windows:** doble clic en `abrir.bat`. Levanta `http://localhost:8000` con Python y abre el navegador en la portada.
- **GitHub Pages:** Settings → Pages → rama `main`, carpeta `/ (root)`. Queda en `https://<usuario>.github.io/<repo>/`.
- El prototipo de docentes y el de test también andan con doble clic sobre su `index.html`. El de alumno necesita `localhost` o GitHub Pages, porque el micrófono no funciona con `file://`.

Usá Chrome o Edge. El alumno necesita internet para el reconocimiento de voz y los modelos de cámara (MediaPipe).

## Prototipo docente

Lo que ve el docente sobre el aula:

- **Un polígono por alumno con tres estados.** Verde agua liso es **Bien**, naranja con un punto es **Atento a esto** (le cuesta) y rosa con "!" es **Urgente**. Urgente queda reservado para alertas de seguridad, cuando un chico está en peligro: desmayo, atragantamiento, forcejeo, humo o una persona sin registro.
- **Ficha del alumno** (clic en el polígono). Muestra qué hace, cómo va y cómo se siente. El docente puede **acercarse y hablar** con el chico, **contarle a Lumen qué le pasa** y **adaptar su algoritmo** (Con bloques, Paso a paso, Repaso de sumas básicas, Más tiempo y menos cuentas). Lumen recomienda el algoritmo según lo que el docente le contó. "Ver más" abre las sugerencias, el progreso, el historial del algoritmo y lo que hablaron, y el estado.
- **Estadísticas** (botón arriba a la derecha). Muestran la precisión de la clase en vivo, la precisión por tipo de cuenta, el error más común, el **algoritmo de toda la clase** y quién podría necesitar asistencia.
- **Panel lateral:** fuente de video (demo o cámara), prueba de alertas de seguridad y registro de la sesión.

En modo demo, la clase corre sola. Tomás no sabe pedir prestado y Mateo cuenta de a uno. Cada tanto, a otro alumno le empieza a costar algo nuevo.

## Test de usabilidad

`test-usabilidad/` es el mismo lente, sin el panel lateral y con un guion:

1. La moderadora elige **Situación 1** o **Situación 2**. El participante toca **Empezar** y el aula pasa a pantalla completa.
2. **Situación 1 · Un alumno no entiende:** Tomás se traba con las restas. El participante se acerca, habla con él, entiende qué le pasa, cambia su algoritmo y Tomás pasa a entender.
3. **Situación 2 · La clase no entiende cómo sumar:** el participante mira las estadísticas, cambia el algoritmo de la clase, espera y ve la mejora. Después encuentra a Mateo, que no mejoró, y le adapta el algoritmo a él.
4. Al completar todo aparece **¡Situación completada!**, con cómo le fue y los botones para pasar a la otra situación, repetirla o exportar el CSV.
5. La tecla **M** abre la consola de la moderadora, con el cronómetro, los hitos, el CSV, el reinicio y "Terminar ahora".

La guía del test (intro, tareas, preguntas y planilla) está en el documento del equipo: https://claude.ai/artifact/W4u5VLucovdtR6zVwtUnuZ

## Iteración a partir de las pruebas

Cambios hechos después de los tests de usabilidad:

- **Alumno (`alumno-test/`):**
  - Antes de la primera multiplicación aparece «¡Ahora multiplicamos!», con voz y un ejemplo («2 × 3 es juntar 2 grupos de 3»). En el test, el único error fue en ese cambio de operación.
  - La pantalla de la cámara explica en palabras simples que Lumen mira las manos y la cara. Mientras juega, el chico ve el ojo 👁 que indica que la cámara está mirando.
  - El final ya no le muestra al chico la atención, la distracción ni el involucramiento. Ve un **camino** con las cuentas que hizo, lo que logró y qué le conviene seguir practicando. La estimación detallada pasó al panel ⚙, rotulada «Para el docente».
- **Docentes (`docentes/` y `test-usabilidad/`):**
  - Las estadísticas y la ficha del alumno ya no se abren a la vez: al abrir una se cierra la otra, para no tapar el aula.
  - La ficha es más corta. «Qué hace» y «Cómo va» quedaron en un solo bloque. «Cómo se siente», el estado orientativo y lo que conviene evitar pasaron a «Ver más».

## Límites

Es un prototipo especulativo. Los alumnos de la demo y sus cuentas son simulados. La lectura de emociones con la cámara es aproximada y no es un diagnóstico. No se graba video ni audio. Alumno y docentes se comunican solo entre pestañas del mismo navegador.
