# Resumen Técnico: Pliego de Prescripciones Técnicas para la Instalación de Infraestructuras de Cableado (CPD UHU)

## 1. Metadatos del documento

- **Título:** Pliego de prescripciones técnicas para la instalación de infraestructuras de cableado que dará soporte a la nueva red de comunicaciones para los investigadores de la Universidad de Huelva.
- **Órgano / Unidad emisora:** Servicio de Informática y Comunicaciones (SIC), Universidad de Huelva (firmado por el Director del Servicio de Informática y Comunicaciones).
- **Fecha:** 1 de abril de 2013 (Huelva).
- **Número de páginas:** 14 páginas.
- **Contexto y relación con el CPD UHU:** Define la infraestructura pasiva de cableado de campus (fibra óptica) y el cableado estructurado e interconexión de fibra óptica del nuevo edificio **"Centro de Redes y Comunicaciones Científicas"** (que aloja el nuevo CPD de la UHU, anexo al edificio Alan Turing), permitiendo desplegar la nueva Red de Comunicaciones Avanzada para investigadores (1 Gbps en puesto de usuario y 10 Gbps en troncal).

---

## 2. Objeto y alcance

### Qué cubre
- **Subsistema de Campus (Sección 3):** Ampliación o sustitución del cableado de fibra óptica existente en el Campus "El Carmen" para conformar:
  - **Anillo troncal a 10 Gbps:** 3 edificios (Nuevo CPD Anexo a Alan Turing, Escuela Técnica Superior de Ingeniería [ETSI] y Pérez Quintero).
  - **Red de acceso al troncal a 10 Gbps:** 11 edificios obligatorios (Escuela de Relaciones Laborales y Trabajo Social, Escuela de Enfermería, Facultad de Ciencias Experimentales, Edificio Marie Curie, CIQSO, Facultad de Derecho, Biblioteca, Facultad de Educación, Facultad de Humanidades, Pabellón Sur y Edificio A. Morales).
- **Obra civil de canalizaciones (Sección 2):** Creación de nuevas canalizaciones y arquetas (acceso a ETSI y acometida al nuevo CPD) y acondicionamiento o saneamiento de canalizaciones existentes si fuera necesario.
- **Subsistema de CPD y edificio "Centro de Redes y Comunicaciones Científicas" (Sección 4):**
  - Cableado estructurado integral llave en mano del edificio (120 tomas RJ45 en Cat. 6a, rack de comunicaciones de 42U en planta primera, latiguillos de parcheo y usuario).
  - Interconexión mediante fibra óptica (OM3 y SM) entre el rack del edificio, el rack de fibra del CPD, el rack de Alan Turing y los 18 racks de servidores existentes del CPD.
- **Bolsa de horas post-proyecto (Sección 5):** 500 horas adicionales a libre disposición de la UHU tras la certificación y ejecución para integración de electrónica de red, adecuación de racks y otras actuaciones de cableado.

### Lotes / Fases y mejoras opcionales
- No se divide en lotes; se exige **oferta única** (no se aceptan variantes).
- **Mejoras valorables (Sección 3.3 y 7):**
  - Inclusión de hasta 5 edificios restantes en la red de acceso: Maxiaulario Galileo Galilei, Maxiaulario Pablo Freire, Edificio Príncipe de Asturias, Pabellón 13 y Edificio Vicente Ferrer.
  - Retirada de cableado sin servicio de la red de canalizaciones.
  - Tiradas de cable de multipares con cabecera en los edificios de la troncal para mantener servicios tradicionales.
  - Incremento de fibras por manguera en enlaces estratégicos del campus.

### Qué queda explícitamente excluido
- **Racks de servidores existentes en el CPD** (el pliego indica explícitamente en las págs. 7 y 9 que los racks de servidores existentes *no son objeto de este concurso*).
- **Electrónica de red activa** (switches, routers, puntos de acceso WiFi; solo se cubren las tomas y el cableado pasivo, más la bolsa de 500 horas para colaborar en su integración posterior).
- **Canalizaciones y mecanismos de puesto de trabajo interiores** del edificio "Centro de Redes y Comunicaciones Científicas" (el cableado Cat. 6a se tiende *sobre canalizaciones y mecanismos existentes*, pág. 7).

---

## 3. Restricciones físicas y de obra civil

- **Dimensiones en m², altura, m³:** No se especifican superficies en m² de salas ni alturas libres en m o volúmenes en m³ en el texto.
  - *Datos extraídos visualmente de planos:*
    - **Pág. 3 (Fig. 1, plano del Campus "El Carmen"):** Cota superior horizontal de **900 m** de ancho del plano del campus; anotación de superficie en la zona superior derecha de **50.769,93 m²** (parcialmente superpuesta con líneas del plano).
    - **Pág. 8 (Planos de planta del edificio "Centro de Redes y Comunicaciones Científicas"):** Cotas de nivel de **+1,05 m** en Planta Baja (vestíbulos de escalera) y **+4,60 m** en Planta Primera (vestíbulos y exterior).
- **Distribución de salas y equipamiento:**
  - *Pág. 7 y Pág. 8 (visual):* El edificio "Centro de Redes y Comunicaciones Científicas" consta de **Planta Baja** (donde se ubica la sala del CPD con 2 filas enfrentadas de racks y despachos/salas con tomas RJ45) y **Planta Primera** (despachos/salas con tomas RJ45 y un espacio específico junto a la escalera derecha para el único centro de cableado del edificio, marcado en azul como `Rack Comunicaciones`).
  - *Pág. 9 y Pág. 10 (visual):* La sala del CPD dispone los **20 racks en 2 filas paralelas enfrentadas con cerramiento de pasillo frío** (10 racks por fila):
    - Fila 1: `Rack-01` a `Rack-04 Servidores`, `Rack Equipos Red`, `Rack Fibra`, `Rack-05` a `Rack-08 Servidores`.
    - Fila 2: `Rack-09` a `Rack-18 Servidores`.
- **Falso suelo / falso techo / cargas estructurales / ubicación de equipos exteriores:** No especificado en el documento.
- **Accesos y condiciones de entorno de obra:**
  - Todas las mediciones expuestas en el pliego son aproximadas y no se ha verificado la totalidad de canalizaciones existentes (posibilidad de visita previa autorizada).
  - Las actuaciones que impliquen parada de servicios de la red actual deberán realizarse **fuera del horario laboral** de la UHU o durante el **mes de agosto de 2013** (pág. 12).
- **Canalizaciones, zanjas y arquetas (texto pág. 3 y planos visuales págs. 3–4):**
  - **Acceso a ETSI (terreno sin urbanizar):** Dos nuevas canalizaciones de aprox. **150 m** (tramo oeste/noroeste según foto aérea pág. 4) y **25 m** (tramo este/sureste según foto aérea pág. 4), alojando **4 tubos de 110 mm de diámetro** cada una.
  - **Acometida al Nuevo CPD (zona ajardinada):** Instalación de **1 nueva arqueta** en la intersección con las canalizaciones actuales y una canalización de aprox. **50 m** (pág. 3 y foto aérea pág. 4, que muestra además el tramo final de entrada al edificio Nuevo CPD) con **4 tubos de 110 mm de diámetro**.
  - **Saneamiento:** Posible necesidad de sanear canalizaciones existentes eliminando tiradas de cable en desuso debido a la heterogeneidad de diámetros de tubos y tamaños de arquetas construidos en distintas etapas.

---

## 4. Requisitos técnicos (obligatorios vs. opcionales) por subsistema

### Procesamiento
- No aplica / no cubierto en este documento.

### Almacenamiento
- No aplica / no cubierto en este documento.

### Comunicaciones y cableado estructurado
- **Obligatorios — Subsistema de Campus (Sección 3):**
  - Capacidad objetivo de la red: **1 Gbps** en puesto de usuario y **10 Gbps (10G Ethernet)** en troncal y accesos.
  - Mangueras de fibra óptica de **12 fibras como mínimo** por tirada, terminadas en paneles en los racks principales de cada edificio.
  - Especificación constructiva de la fibra de exterior: **armadura de acero corrugado**, protección **antirroedores** y **antihumedad**, cubierta **libre de halógenos** y **protección UV**.
  - Compatibilidad garantizada para tráfico **10G Ethernet** con equipamiento de los principales fabricantes.
  - **Anillo troncal:** Nuevo CPD (Anexo a Alan Turing), ETSI y Pérez Quintero (esquema visual en pág. 5).
  - **Red de acceso al troncal:** 11 edificios especificados en la sección 3.2 (esquema visual en pág. 6).
- **Obligatorios — Cableado del edificio "Centro de Redes y Comunicaciones Científicas" (Sección 4.1):**
  - **120 tomas RJ45** en **UTP Categoría 6a**: 60 puestos de usuario con caja doble (120 tomas contando o incluyendo las 2 tomas simples para puntos de acceso WiFi; el pliego indica 120 tomas RJ45 en cajas dobles excepto 2 simples para WiFi).
  - Instalación **llave en mano**, incluyendo latiguillos de parcheo y de usuario.
  - Todos los materiales de conexión del **mismo fabricante y serie**, con **garantía mínima de 15 años** avalada por el fabricante.
  - **1 rack de comunicaciones** en planta primera de **42U** y **800 x 800 mm**, con ventilación forzada por extracción de aire superior, acometida eléctrica con **regleta de al menos 10 tomas tipo Schuko**, sistema de guía de latiguillos y pasacables.
  - **Certificación completa** de la instalación con herramienta tipo Fluke *(referencia del pliego)* o similar según normativa Cat. 6a.
  - **Etiquetado** según indicaciones de la UHU y documentación en plano tipo AutoCAD *(referencia del pliego)*.
- **Obligatorios — Cableado en racks del CPD (Sección 4.2 y esquemas págs. 8–11):**
  - Interconexión desde el **Rack Fibra** central existente en el CPD:
    - **18 tiradas** de mangueras de **24 fibras OM3** hacia los 18 racks de servidores (`Rack-01` a `Rack-18`). Cada rack de servidores recibe 1 panel de fibra óptica de **24 conectores SC** y un pasahilos horizontal en su parte superior (pág. 10).
    - **1 tirada** compuesta por **3 mangueras de 24 fibras OM3 + 3 mangueras de 24 fibras SM** (total 144 fibras) hacia el rack de cableado de la sala de comunicaciones del edificio Alan Turing (pág. 9 y pág. 11).
    - **1 tirada** compuesta por **1 manguera de 24 fibras OM3 + 1 manguera de 24 fibras SM** (total 48 fibras) hacia el rack de comunicaciones del edificio "Centro de Redes y Comunicaciones Científicas" (pág. 8 y pág. 9).
  - **Detalle del Rack Fibra del CPD (pág. 11 visual):** Total de **26 paneles de fibra óptica de 24 conectores SC** (624 conectores SC) intercalados con pasahilos horizontales: 2 paneles hacia rack de edificio + 6 paneles (3 OM3 + 3 SM) hacia Alan Turing + 18 paneles hacia racks de servidores.
- **Opcionales / Mejoras (Secciones 3, 3.3 y 7):**
  - Incremento del número de fibras por manguera en enlaces estratégicos.
  - Inclusión de hasta 5 edificios adicionales (apartado 3.3) en la red de acceso.
  - Retirada de cableado sin servicio de las canalizaciones.
  - Tiradas de cable multipares con cabecera en edificios de la troncal.

### Climatización
- **No aplica / no cubierto como subsistema independiente en este documento.**
  - *Única mención puntual:* El rack de comunicaciones de 42U en planta primera del edificio "Centro de Redes y Comunicaciones Científicas" debe incluir **ventilación forzada por extracción de aire en la parte superior** (pág. 7), y en el CPD se menciona que los racks existentes tienen **cerramiento de pasillo frío** (pág. 9).

### Subsistema eléctrico
- **No aplica / no cubierto como subsistema independiente en este documento.**
  - *Única mención puntual:* El rack de comunicaciones de 42U en planta primera debe contar con acometida eléctrica mediante una **regleta de al menos 10 tomas tipo Schuko** (pág. 7).

### Monitorización, gestión y seguridad
- No aplica / no cubierto en este documento.

---

## 5. Normativas y estándares exigidos

- El pliego **no cita códigos concretos** de normas (como TIA-942, Tier, ASHRAE, REBT, CTE o RITE).
- Únicamente exige de forma genérica que la infraestructura esté instalada según *"estándares y normativas que permitan asegurar la calidad y compatibilidad de las comunicaciones"* (pág. 2) y que la certificación Cat. 6a se realice *"conforme a las normativas habituales y categoría 6a"* (pág. 7).
- Para la entrega electrónica de ofertas se recomienda el formato estándar **ISO/IEC OpenDocument (ODF)** o **PDF** (pág. 14).

---

## 6. Condiciones económicas, plazos, garantías, mantenimiento y entregables / criterios de evaluación

- **Presupuesto de referencia (Sección 6):** **140.000 € (IVA excluido)**. Oferta única, sin variantes.
- **Plazos y planificación (Sección 5):**
  - No se fija un plazo total de ejecución en meses, pero el proyecto inicia con reunión de replanteo (acta de replanteo) y seguimiento mediante **reuniones semanales**.
  - Cortes de red restringidos a **fuera de horario laboral** o **mes de agosto de 2013**.
- **Garantías y mantenimiento (Secciones 4.1, 5 y 7):**
  - **Garantía y mantenimiento del proyecto:** Mínimo **2 años** (ampliable hasta +24 meses como mejora), incluyendo reparación y sustitución de componentes con **intervención técnica in-situ** y **tiempo de respuesta máximo de siguiente día laborable** desde notificación formal.
  - **Garantía de fabricante del cableado estructurado (Cat. 6a):** Mínimo **15 años** avalada por el fabricante.
  - **Bolsa de horas adicional:** **500 horas** a libre disposición de la UHU tras la certificación y ejecución.
- **Entregables finales en formato electrónico (Sección 5):**
  - Diseño y esquema de la infraestructura instalada y detalle de tiradas de fibra por canalización (incluyendo planos tipo AutoCAD *(referencia del pliego)*).
  - Mediciones y certificaciones: distancias de cable, cumplimiento normativo, atenuación y reflectometrías (OTDR) de fibra óptica y parámetros de cableado horizontal Cat. 6a.
  - Certificado de cumplimiento normativo de los elementos de cableado.
  - Certificado de garantía del cableado expedido por el fabricante.
- **Criterios de valoración (Sección 7):**
  - **Juicio de valor (45%):**
    1. *Solución Técnica* (**35,00%**): calidad, memoria justificativa, adaptación presente/futura, orden/claridad, escalabilidad, mínimo impacto en red actual y ocupación de canalizaciones.
    2. *Servicios* (**10,00%**): plan de instalación/documentación/certificaciones, plan de mantenimiento e incidencias, RR. HH. asignados, referencias demostrables en proyectos nacionales similares.
  - **Mediante fórmula (55%):**
    3. *Importe económico* (**40,00%**): `Puntos = 35 + [5 x (140000 - Oferta) / (140000 - Oferta_mínima)]`.
    4. *Mejoras de cableado a restantes edificios* (**5,00%**): 1 punto por cada edificio del apartado 3.3 (máx. 5 puntos).
    5. *Mejora de garantía y mantenimiento* (**10,00%**): 0,4 puntos por mes adicional (máx. 24 meses).
