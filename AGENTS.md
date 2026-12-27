# AGENTS.md — Guía para Agentes IA del Proyecto DGCD

Este documento proporciona el contexto, las fuentes de verdad y las convenciones técnicas del proyecto para cualquier agente de IA que colabore en el desarrollo de la memoria.

---

## 1. Contexto del Proyecto

- **Asignatura:** Diseño y Gestión de Centros de Datos (DGCD).
- **Titulación:** Máster Universitario en Ingeniería Informática — Universidad de Huelva (DIESIA).
- **Objetivo:** Diseñar un **Centro de Procesamiento de Datos (CPD)** para el **Campus El Carmen (Universidad de Huelva)** basado en el pliego de condiciones técnico, el estándar **TIA-942** y las guías **ASHRAE**, entregando una memoria técnica en **LaTeX** y una presentación oral.
- **Evaluación:** Memoria (50 % de la nota: Diseño 50 %, Estructura 20 %, Presentación 20 %, Originalidad 10 %) + Exposición oral (40 %).

---

## 2. Fuentes de Verdad y Orden de Prevalencia

Antes de redactar o dimensionar cualquier subsistema, consulta los resúmenes consolidados del repositorio:

1. **`ENUNCIADO.pdf`:** Define las 3 tareas obligatorias (Estado del Arte, Diseño del CPD en 11 puntos y Reflexión), normas formales y rúbrica.
2. **`Pliego_CPD_UHU/resumen_general.md` y `Pliego_CPD_UHU/puntos_clave.md`:**
   - **Prevalece la *Revisión de alcance definitivo CPD UHU* (2018)**, complementada por la acometida eléctrica exterior (2015) y el cableado de campus/edificio (2013).
   - **Restricciones fijas del pliego:**
     - Superficie total: **220 m²** (Sala IT de ~170 m² + 2 salas técnicas A y B de ~25 m² c/u), falso suelo 50 cm, falso techo 40 cm, 4 puertas con control biométrico.
     - Armarios y pasillo frío: **20 racks** de **800 × 1200 mm** en 2 filas de 10 (reserva espacial hasta 52 racks) con confinamiento de pasillo frío de 1200 mm.
     - Climatización: arquitectura **aire-agua 2N (criterio Tier III)** con 2 enfriadoras en cubierta (94,9 kW c/u), 4 climatizadoras de precisión (50,8 kW sensibles c/u) y 2 fancoils.
     - Subsistema eléctrico: acometida exterior con CT de 630 kVA y Grupo Electrógeno de **450 kVA / 360 kW**; distribución interior en **2 cadenas independientes A/B (1+1, Tier III)** con **2 SAIs de 80 kVA / 72 kW** (10 min de autonomía, reserva hasta 4 SAIs), 4 blindobarras y 20 PDUs monitorizadas.
     - PCI y seguridad: **4 detectores precoces por aspiración (VESDA)** (extinción por gas excluida en Rev. 2018), **4 terminales biométricos**, 2 cámaras y central web ambiental.
     - *Nota:* El pliego no cubre servidores, almacenamiento, arquitectura detallada de electrónica activa ni DCIM; deben diseñarse de cero manteniendo coherencia con la infraestructura anterior.
3. **`Alberto/resumen_general.md` y `Alberto/puntos claves.md`:** Material propio del equipo con dos líneas diferenciadoras: propuesta híbrida **HCI + NAS 10G** (apoyada en el TFM del caso CADI) y **anexo de recuperación térmica** (estudiado y descartado del presupuesto base por CAPEX, estacionalidad y riesgo de *Legionella* según RD 487/2022).
4. **`Memoria_Proyectos/resumen_general.md` y `Memoria_Proyectos/puntos_proyecto.md`:** Síntesis de proyectos de años anteriores usada **solo** para identificar patrones y evitar errores frecuentes. **Está terminantemente prohibido copiar texto o diseños de `Proyecto1.pdf`–`Proyecto5.pdf`.**
5. **`PROMPT_ORQUESTADOR.md`:** Metodología de coordinación por fases del proyecto.

---

## 3. Estructura de la Memoria en LaTeX (`memoria/`)

Todo el documento se ensambla desde `memoria/main.tex` en un único PDF:

- `memoria/config/`: `paquetes.tex`, `estilo.tex`, `comandos.tex` (metadatos y macro `\pendiente{}`).
- `memoria/frontmatter/`: `portada.tex`, `resumen.tex` (debe ir justo después de los índices), `acronimos.tex`.
- `memoria/capitulos/`:
  - `01_introduccion.tex` (incluye la tabla de planificación temporal).
  - `02_estado_del_arte.tex` (Tarea 1).
  - `03_diseno_cpd.tex` (Tarea 2, incluye los 11 subapartados en `capitulos/diseno/01_*.tex` a `11_*.tex`).
  - `04_reflexion.tex` (Tarea 3).
- `memoria/anexos/`: `A_configuraciones_emuladores.tex`, `B_recuperacion_termica.tex`.
- `memoria/bibliografia/referencias.bib`: base BibLaTeX (estilo IEEE con `biber`).
- `memoria/figuras/` y `memoria/tablas/`: recursos gráficos y tablas externas.

### Compilación
Desde `memoria/` (requiere TeX Live con `pdflatex`, `biber` y `latexmk`):
```bash
cd memoria
make          # Compila en build/main.pdf y copia a memoria_cpd_uhu.pdf
make watch    # Recompilación continua al guardar
make clean    # Limpia auxiliares
```
*(No subas nunca `memoria/build/` ni archivos auxiliares `.aux`, `.log`, `.pdf` generados; están cubiertos por `.gitignore`).*

---

## 4. Convenciones de Redacción y LaTeX

1. **Idioma y tono:** Español técnico, preciso y formal. No reproducir literalmente el texto del enunciado (salvo los títulos de Tareas/apartados).
2. **Acrónimos obligatorios:** Define todo acrónimo nuevo en `memoria/frontmatter/acronimos.tex` con `\newacronym{clave}{SIGLA}{Significado}` y cítalo en el texto con `\gls{clave}` (o `\glspl{clave}` en plural).
3. **Unidades y rigor físico:** Usa `siunitx` (`\SI{80}{kVA}`, `\SI{220}{\square\meter}`). **No confundas potencia (`kW` / `kVA`) con energía (`kWh`)** al dimensionar la autonomía de baterías de los SAIs, y verifica que la potencia del grupo electrógeno cubra siempre las cargas críticas y clima de respaldo.
4. **Figuras y tablas:** Toda figura o tabla debe tener `\caption{...}`, `\label{fig:...}` / `\label{tab:...}`, estar referenciada en el texto (`Figura~\ref{...}`, `Tabla~\ref{...}`) y explicada. Usa `booktabs` (`\toprule`, `\midrule`, `\bottomrule`) en las tablas. Guarda las imágenes en `memoria/figuras/`.
5. **Bibliografía:** Añade las fuentes en `memoria/bibliografia/referencias.bib` y cítalas con `\cite{clave}`. Prioriza estándares oficiales (TIA-942, ASHRAE, ISO/UNE, RD) y documentación técnica oficial frente a blogs genéricos.
6. **Bloques pendientes:** Si dejas algún dato o subsección sin cerrar, márcalo explícitamente con `\pendiente{Descripción breve de lo que falta}`.

---

## 5. Coherencia Transversal y Errores a Evitar

Al modificar cualquier capítulo, comprueba que las cifras cuadran con el resto de la memoria:
- **Número de racks y ocupación U** $\leftrightarrow$ **Cómputo, almacenamiento y cableado** $\leftrightarrow$ **Presupuesto**.
- **Consumo eléctrico IT (kW)** $\leftrightarrow$ **Carga térmica (kW térmicos)** $\leftrightarrow$ **Climatización** $\leftrightarrow$ **Dimensionamiento de SAIs, PDUs y Grupo Electrógeno**.
- **Requisitos mínimos de rúbrica que no pueden faltar:**
  - Resumen ejecutivo inmediatamente después de los índices.
  - Glosario completo de acrónimos y tabla de planificación temporal.
  - Tabla comparativa homogénea de **ventajas y desventajas** en el Estado del Arte.
  - Evidencias reales de configuración en emuladores (capturas y volcados en Anexo A).
  - Plataforma **DCIM** unificada y **diagrama de bloques global único** (hardware + software).
  - Presupuesto completo (incluyendo licencias, cableado, mano de obra y mantenimiento/OPEX, sin olvidar qué parte corresponde a obra civil/pliego).
  - **Tarea 3 (Reflexión)** práctica y comparativa frente al Estado del Arte.

---

## 6. Flujo de Trabajo en Git

- Trabaja con **commits claros y atómicos** por apartado o subsistema (o en ramas por tema antes de fusionar a `main`).
- Haz `git pull --rebase` antes de subir cambios para evitar conflictos en `main.tex`, `acronimos.tex` o `referencias.bib`.
