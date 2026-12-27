# Resumen Técnico: Pliego de Prescripciones Técnicas CPD UHU

## 1. Metadatos del documento
- **Título**: *Pliego de prescripciones técnicas para el suministro e instalación de la infraestructura tecnológica del Centro de Proceso de Datos*.
- **Organismo**: Servicio de Informática y Comunicaciones (SIC) — Universidad de Huelva (UHU).
- **Fecha**: 30 de abril de 2010 (firmado por el Director del SIC y el Coordinador Técnico).
- **Extensión**: 8 páginas.
- **Contexto y relación con el CPD UHU**: Define las condiciones técnicas para dotar de infraestructura tecnológica y poner en explotación la nueva sala del CPD en un edificio anexo de nueva construcción (entonces en periodo de licitación de obra), tomando como punto de partida el CPD existente (dos salas contiguas que suman 45 m²).

---

## 2. Objeto y alcance
- **Objeto**: Suministro, instalación, puesta en servicio y explotación de la infraestructura tecnológica necesaria para albergar y operar el nuevo CPD del SIC de la UHU en condiciones de **alta disponibilidad** (continuidad de producción ante fallos, mantenimiento o actualizaciones).
- **Alcance cubierto**:
  - Subsistema eléctrico (SAI, cuadro de distribución y electrificación a racks).
  - Subsistema de climatización.
  - Armarios racks, canalizaciones y cableado estructurado.
  - Equipamiento activo de comunicaciones e interconexión con el troncal UHU.
  - Sistema de monitorización, inventario, gestión y alertas de la infraestructura física.
  - Documentación completa de la instalación, mantenimiento y maniobra.
  - Actuaciones necesarias sobre el equipamiento existente para garantizar el correcto funcionamiento de la solución ofertada.
- **Lotes / Fases**:
  - **Sin división en lotes**: debe presentarse una única oferta con plan técnico y plan económico.
  - **Fases**: la instalación se ejecutará una vez finalizado el acondicionamiento constructivo de la nueva sala. *(Nota: el índice de la página 1 lista un apartado «4. Traslado de equipos», pero el cuerpo del documento no desarrolla dicho traslado y el apartado 4 corresponde a plazos, garantía y mantenimiento).*
- **Exclusiones explícitas**:
  - Obra civil y acondicionamiento arquitectónico de la nueva sala (cerramientos, techo practicable, suelo técnico, altura útil, puerta y accesos).
  - Grupo electrógeno del edificio (el pliego exige conectar la climatización al grupo del edificio, no suministrarlo).

---

## 3. Restricciones físicas y de obra civil

### Nueva sala del CPD (datos textuales y plano inferior, págs. 3–4)
- **Superficie**: **156 m²** diáfanos.
- **Dimensiones en planta** *(extraídas del texto y cotas visuales del plano de la pág. 3)*: **26 m** de largo × **6 m** de ancho.
- **Altura utilizable**: **260 cm** (2,60 m; volumen útil aproximado inferido: ~405,6 m³).
- **Falso suelo (suelo técnico)**: **50 cm**.
- **Falso techo (techo practicable)**: **40 cm** en toda la sala.
- **Cerramientos y accesos**:
  - Sin ventanas ni accesos desde el exterior.
  - Puerta de entrada con ancho de **150 cm** y acceso amplio y fácil desde la puerta principal del edificio.
  - *(Visual, plano pág. 3)*: La sala («Nuevo CPD») se ubica en planta rectangular alargada; se observan **dos puertas de doble hoja** que abren hacia el interior (una en el muro inferior, comunicada con la zona de escaleras/distribución del edificio, y otra en el tabique izquierdo, hacia un espacio anexo) y pilares estructurales perimetrales integrados en los muros longitudinales.
- **Cargas estructurales y ubicación de equipos exteriores**: No especificadas en el documento.

### Escenario actual de referencia (datos textuales y plano superior, págs. 2–3)
- **Superficie**: **45 m²** totales en dos salas contiguas: sala original (**27 m²**) + ampliación de 2005 (**18 m²**).
- **Distribución observada en plano** *(visual, pág. 3)*:
  - *Ampliación Sala de Máquinas* (izquierda): 3 racks de servidores y 1 unidad de climatización en pared superior; cuadro eléctrico, 2 unidades SAI y 1 rack de servidores en pared inferior; puertas de doble hoja hacia el exterior/pasillo y hacia la sala principal.
  - *Sala de Máquinas* (derecha): 2 servidores individuales, 3 racks de servidores, 1 rack de comunicaciones y 2 unidades de climatización en pared superior; 1 unidad de climatización en pared derecha; 5 racks de servidores en pared inferior.
- **Infraestructura existente** *(texto, pág. 2)*: 12 racks de 42U completos + 1 rack de comunicaciones; SAI de 100 kVA al 45 % de carga; alimentación trifásica desde centro de transformación a 400 m y línea auxiliar de grupo electrógeno de 120 kVA.

---

## 4. Requisitos técnicos por subsistema

### Procesamiento
- **No aplica / no cubierto en este documento** (no se licitan servidores ni software de virtualización).

### Almacenamiento
- **No aplica / no cubierto en este documento**.

### Comunicaciones y cableado estructurado
- **Obligatorios**:
  - **20 armarios racks** diseñados para máxima evacuación de calor, distribución de potencia y guiado de cables:
    - Bastidor estándar **19"**, ancho **750–800 mm**, alto **42U**, fondo **1000–1100 mm**, con guiacables.
    - Puertas de rejilla completamente ventiladas, con apertura de doble puerta en la parte trasera.
    - Serigrafiado de unidades «U» en parte delantera y trasera.
    - Electrificación conforme al subsistema eléctrico (doble acometida y ATS).
  - **Canalización**: todas las instalaciones objeto del contrato deben ser canalizadas, acoplándose los armarios a dicha canalización (el licitador debe describir el tipo de canalización).
  - **Cableado estructurado**: suministro e instalación de cableado, guías y canalizaciones para interconectar **al menos 300 equipos finales** distribuidos uniformemente en los racks.
  - **Velocidades garantizadas**: mínimo **1 Gbps** para equipos finales y **10 Gbps** para equipamiento troncal o de alto rendimiento.
  - **Equipamiento activo de comunicaciones**:
    - **300 puertos 100/1000 Mbps** y enlace con el troncal de la red UHU a **10 Gbps**.
    - Matriz de conmutación con alto rendimiento garantizado incluso al **100 % de ocupación de puertos**.
    - **100 % compatible** con el equipamiento y la gestión de red instalados en la UHU.
- **Opcionales / valorables**:
  - Conjuntos monitor-teclado-ratón y concentradores KVM de **32 puertos**.
  - Características de alta disponibilidad, escalabilidad y gestión en la electrónica de red.

### Climatización
- **Obligatorios**:
  - Consignas en **pasillos fríos**: temperatura de **22 °C ± 3 °C** y humedad relativa del **50 % ± 10 %**.
  - **Diseño redundante**: ante el fallo de cualquier elemento, debe mantenerse el flujo y la temperatura del aire suministrado al equipamiento.
  - **Alimentación eléctrica**: conectado al **grupo electrógeno del edificio (no al SAI)**, con **arranque automático sin intervención humana** tras caída de suministro eléctrico cuando arranque el grupo.
  - Refrigeración uniforme, adaptable y fácilmente escalable conforme aumente el número de racks/servidores.
  - Procedimientos de reparación sencillos, rápidos y sin desmontaje complejo.
  - Gestión y monitorización mediante **SNMP**.
- **Opcionales / valorables**: No se especifican requisitos opcionales diferenciados.

### Subsistema eléctrico
- **Obligatorios**:
  - **SAI (UPS) on-line**, de alto rendimiento y autonomía escalable, con entrada y salida **trifásica**.
  - Potencia de salida mínima de **110 kVA**, ampliable.
  - Autonomía mínima de **10 minutos**.
  - Alto nivel de redundancia en su funcionamiento.
  - Operaciones de mantenimiento y ampliaciones **en caliente**.
  - Gestión y monitorización por **SNMP** a través de red Ethernet.
  - **Armario de distribución eléctrica** en el CPD con protecciones magneto-diferenciales, conexionado del SAI y distribución escalable hacia los racks.
  - **Redundancia en rack**: diferentes acometidas desde el cuadro eléctrico a los racks e instalación en los armarios de un **Interruptor de Transferencia Automático (ATS)** conectado al regletero eléctrico para equipos con una sola fuente de alimentación.
- **Opcionales / valorables**:
  - Flexibilidad, modularidad y diseño específico para CPDs en el sistema SAI.

### Monitorización, gestión y seguridad
- **Obligatorios**:
  - Sistema de monitorización (detección y anticipación de problemas) y sistema de inventario y gestión de la infraestructura física del CPD.
  - Acceso mediante **navegador web**, utilizando **protocolos estándares**.
  - Integración con el sistema de alertas actual (o provisión de uno) con notificaciones vía **SMS y correo electrónico**, permitiendo perfiles de alertas y responsables a notificar.
- **No cubierto / sin especificar**: Control de accesos, CCTV y detección/extinción de incendios no se mencionan en el pliego.

---

## 5. Normativas y estándares exigidos
- El documento **no exige normativas específicas de diseño de CPDs o instalaciones** (no cita TIA-942, Tier, ASHRAE, REBT, CTE ni RITE).
- Únicamente requiere:
  - Uso de **protocolos estándares** en monitorización y alertas (citando **SNMP** y **Ethernet**).
  - Documentación electrónica de las ofertas entregada preferiblemente en formato estándar **ISO/IEC OpenDocument (ODF)** o **PDF**.

---

## 6. Condiciones económicas, plazos, garantías, mantenimiento y criterios de evaluación
- **Presupuesto de referencia**: **600.000 €** (IVA NO incluido).
- **Plazo de ejecución**: Máximo **3 meses** desde la fecha designada por la UHU (tras finalizar la obra de acondicionamiento de la sala).
- **Garantía y mantenimiento**:
  - Garantía integral **in-situ** mínima de **2 años** para equipos, materiales e instalación.
  - Servicio técnico de asistencia durante la garantía con tiempo de reacción máximo del **siguiente día laboral**.
  - **Ampliación**: se valorará ampliar el periodo de garantía; la oferta económica debe incluir el coste anual de ampliación de garantía y mantenimiento tras el periodo inicial.
- **Presentación de ofertas y entregables**:
  - Oferta única compuesta por **plan técnico** (descripción de la solución, canalización y mejoras) y **plan económico** (desglose por elementos, mejoras y coste anual post-garantía), acompañada de copia electrónica en **CD o DVD** (preferiblemente ODF o PDF).
  - A la entrega de la obra: documentación completa de la instalación, mantenimiento y maniobra.
- **Criterios de valoración (100 %)**:
  1. **Solución Técnica — 45,00 %**: adecuación a innovación tecnológica; dimensionamiento y calidad del servicio; modularidad y evolución futura; integración, orden y claridad en cableado y canalizaciones; facilidad de mantenimiento y reducción de costes de operación.
  2. **Importe económico — 40,00 %**: reducción sobre el importe de licitación.
  3. **Servicios — 15,00 %**: detalle del plan de mantenimiento y gestión de averías; procedimientos de interlocución técnica y comercial; referencias demostrables en proyectos nacionales similares.
