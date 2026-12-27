# Proyecto DGCD — Diseño de un Centro de Procesamiento de Datos (CPD)

Trabajo Práctico de la asignatura **Diseño y Gestión de Centros de Datos** (Máster Universitario en Ingeniería Informática, Universidad de Huelva).

El objetivo del proyecto es diseñar un Centro de Procesamiento de Datos para la **Universidad de Huelva (Campus El Carmen)** tomando como referencia el pliego de condiciones técnico, el estándar **TIA-942** y las recomendaciones **ASHRAE**, cubriendo el estado del arte, el diseño completo de infraestructura física y TI, la configuración verificada en emuladores, el presupuesto integral y la reflexión crítica final.

---

## Estructura del repositorio

```text
.
├── ENUNCIADO.pdf          # Enunciado oficial y rúbrica de evaluación
├── PROMPT_ORQUESTADOR.md  # Instrucciones de coordinación del proyecto
├── Pliego_CPD_UHU/        # Pliegos de condiciones de la UHU y resúmenes
├── Memoria_Proyectos/     # Proyectos de referencia de años anteriores y análisis
├── Alberto/               # Documentación técnica adicional (HCI y recuperación térmica)
└── memoria/               # Proyecto LaTeX modular de la memoria final
```

### Organización de `memoria/`

```text
memoria/
├── main.tex               # Documento principal (ensambla todo en un único PDF)
├── .latexmkrc             # Configuración de latexmk (salida en memoria/build/)
├── Makefile               # Atajos de compilación y limpieza
├── config/                # Paquetes, estilos visuales y macros personalizadas
├── frontmatter/           # Portada, resumen ejecutivo y glosario de acrónimos
├── capitulos/             # Capítulos principales y subapartados de diseño
├── anexos/                # Anexos técnicos (emuladores, recuperación térmica)
├── bibliografia/          # Base de datos BibTeX (referencias.bib)
├── figuras/               # Imágenes, planos y diagramas
└── tablas/                # Tablas externas (opcional)
```

---

## Compilación de la memoria en local

Cuando tengas **TeX Live** instalado en local, puedes compilar toda la memoria en un único PDF desde el directorio `memoria/`:

```bash
cd memoria
make
```

O directamente con `latexmk`:

```bash
cd memoria
latexmk
```

El PDF generado se guardará en `memoria/build/main.pdf` (y `make` lo copiará también como `memoria/memoria_cpd_uhu.pdf`).

### Otros comandos útiles del `Makefile`

- `make watch`: recompila automáticamente cada vez que guardes un `.tex`.
- `make clean`: limpia archivos auxiliares manteniendo el PDF.
- `make distclean`: elimina por completo el directorio `memoria/build/`.

### Instalación rápida de TeX Live en Linux

- **Arch Linux / Manjaro:**
  ```bash
  sudo pacman -S texlive-basic texlive-latexrecommended texlive-latexextra texlive-langspanish texlive-bibtexextra biber
  ```
- **Debian / Ubuntu:**
  ```bash
  sudo apt update && sudo apt install texlive-latex-base texlive-latex-recommended texlive-latex-extra texlive-lang-spanish texlive-bibtex-extra biber latexmk
  ```
