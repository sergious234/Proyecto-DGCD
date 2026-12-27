# Resumen Técnico: Diseño de un Centro de Procesamiento de Datos (Proyecto 5)

## 1. Estructura general y aspectos formales

El documento consta de 50 páginas (numeradas de la 1 a la 49 tras la portada) y se organiza en **8 capítulos principales**:

1. **Estado del arte** (visión general de los datos, introducción a los niveles TIER y ejemplos reales de TIER IV, TIER III, TIER II y TIER I).
2. **Diseño y estructura del Centro de Procesamiento de Datos** (distribución física, topología lógica, servidores finales, capa de acceso, agregación y núcleo, router de borde, almacenamiento, cableado estructurado, armarios, configuración de equipos y diseño *n-Tier*).
3. **Cálculo de potencia**.
4. **Sistema de refrigeración**.
5. **Alimentación**.
6. **Sistema antiincendios**.
7. **Presupuesto**.
8. **Bibliografía**.

En cuanto a los aspectos formales:
- **Índices**: Incluye índice de contenidos, índice de figuras (35 figuras), índice de ecuaciones (3 ecuaciones) e índice de tablas (2 tablas).
- **Resumen ejecutivo**: **No incluye** resumen ejecutivo tras el índice; pasa directamente al capítulo 1.
- **Glosario de acrónimos**: **No incluye** glosario de acrónimos. Únicamente emplea algunas notas al pie puntuales para aclarar conceptos como *agente limpio*, *PUE* (*Power Usage Effectiveness*) o *pulso electromagnético* (PEM).
- **Planificación temporal**: **No incluye** tabla de tareas, cronograma ni planificación temporal del proyecto.
- **Bibliografía y fuentes**: El capítulo 8 recopila enlaces web, mayoritariamente hojas de datos técnicos de equipamiento, listados de certificaciones TIER, un portal meteorológico oficial nacional y artículos técnicos sobre refrigeración y redundancia eléctrica.
- **Anexos**: **No incluye** anexos.

---

## 2. Tarea 1 — Estado del Arte

### Enfoque del estudio práctico
Tras una breve introducción sobre el valor de los datos y la clasificación de disponibilidad según niveles **TIER (I a IV)**, el documento aborda el estado del arte describiendo **6 centros de datos reales** (nacionales e internacionales) agrupados de mayor a menor nivel de certificación:
- **TIER IV (2 ejemplos)**: Un gran centro corporativo del sector textil en el norte de España (con miles de servidores, gran despliegue de fibra, duplicación eléctrica y autonomía de generadores de una semana) y un centro de *colocation* en EE. UU. (con mantenimiento concurrente, autenticación biométrica, sistemas de detección/extinción con agente limpio, 16 MW en generadores, 9 MW en SAI, PUE esperado de 1,2 y múltiples redes de fibra).
- **TIER III (2 ejemplos)**: Un complejo corporativo del sector asegurador en Madrid (estructurado en tres módulos autónomos con esquema activo-activo y respaldo en otra provincia) y un centro subterráneo de alta seguridad en Noruega (instalado en un antiguo búnker en la montaña con cobertura de granito frente a pulsos electromagnéticos, alimentación hidroeléctrica, refrigeración por gravedad con agua de fiordo a 8 °C, redundancia N+N en clima y sistema hipóxico antiincendios).
- **TIER II (2 ejemplos)**: Un centro de servicios tecnológicos en Valencia (con esquema síncrono activo-activo entre instalaciones distintas) y un centro neutral en Luxemburgo (que combina salas TIER II y TIER IV, reduce su PUE de 1,35 a 1,25 y emplea *free cooling* directo con aire exterior sin agua cuando la temperatura baja de 8 °C).
- **TIER I**: No presenta ejemplos reales, justificando que las organizaciones prefieren certificar al menos un nivel TIER II por su mejor relación disponibilidad/inversión.

### Criterios comparados
Los casos reales se describen de forma narrativa sin una matriz homogénea de criterios. Según el caso, se mencionan: nivel TIER y disponibilidad, superficie, capacidad energética/refrigeración, redundancia eléctrica y de climatización, PUE y uso de *free cooling*, seguridad física (biometría, protección PEM), sistemas antiincendios (agente limpio, ventilación hipóxica) y conectividad de red. No se analizan de manera sistemática criterios como coste de implantación, modularidad o monitorización en todos los ejemplos.

### Formato de la tabla comparativa de ventajas/desventajas
**No existe tabla comparativa** de ventajas y desventajas en el Estado del Arte; la exposición se limita a texto descriptivo acompañado de fotografías exteriores.

---

## 3. Tarea 2 — Diseño del CPD

### Instalación física
- **Distribución de salas**: Se incluye un diagrama de distribución física en planta con varias zonas diferenciadas:
  - Una **sala técnica** independiente a la izquierda destinada al desembalaje y montaje previo de equipos nuevos, evitando realizar estas tareas dentro de la sala IT.
  - Salas colindantes para alojar los **SAI** y las **unidades de refrigeración**.
  - La **sala de máquinas (sala IT)** contigua a la sala de refrigeración.
  - Una zona **exterior** para los grupos electrógenos duplicados y su depósito de combustible.
- **Disposición de racks y conducción de aire**: Los 10 armarios rack se colocan enfrentados en dos filas (etiquetados en dos bloques pensando en futuras ampliaciones) formando un **pasillo frío central cerrado**, por donde se inyecta aire frío impulsado a través de suelo técnico.

### Sistema de procesamiento
- **Dimensionamiento**: Diseñado para dar servicio a **300 servidores finales**, combinando dos tipologías:
  - **160 servidores blade** de media altura alojados en **10 chasis de 10U** (16 servidores por chasis). Cada chasis incorpora 6 fuentes de alimentación redundantes intercambiables en caliente, 9 módulos de ventilación intercambiables en caliente, 6 módulos de E/S y un switch KVM integrado. Cada servidor blade monta 2 procesadores de 14 núcleos, 64 GB de RAM DDR4, 2 unidades SSD de 480 GB y tarjeta de red dual de 10 GbE.
  - **140 servidores rack de 1U**, cada uno con 1 procesador de 6 núcleos, 8 GB de RAM, 1 SSD de 480 GB, fuente de alimentación redundante de 550 W y adaptador Ethernet de 1 GbE (conectados en red mediante enlaces de acceso de 10 GbE según el apartado de cableado).
- **Virtualización y arquitectura lógica**: Se plantea un diseño **n-Tier** en tres capas separadas lógicamente mediante segmentos de red (*Front-end* web, capa intermedia de *Aplicación* y *Back-end* de bases de datos) para evitar que coexistan en el mismo servidor físico. No se especifica ningún hipervisor o plataforma de virtualización comercial concreta, aunque se destaca la aptitud de los servidores blade para entornos virtualizados y el soporte de VXLAN en conmutación.

### Sistema de almacenamiento
- **Arquitectura**: Sistema **NAS** (*Network Attached Storage*) conectado a la red corporativa para ofrecer almacenamiento centralizado, escalable y accesible como nube privada.
- **Equipamiento y capacidad**: Cabinas NAS de 16 bahías SAS con 128 GB de RAM, puertos 10 GbE SFP+ y tarjeta de red de doble puerto de 40 GbE QSFP+, ampliadas con **2 módulos de expansión** de 16 bahías (3U cada uno). Se equipan con **56 discos duros SAS 3.0** de 6 TB a 7.200 rpm (capacidad bruta declarada de 240 TB). En el apartado de cableado se indica que el servidor NAS está duplicado por redundancia (aunque en presupuesto y tabla de potencia figura 1 unidad principal y 2 expansiones).
- **Redundancia**: Configurado en **RAID 6** (doble paridad distribuida a nivel de bloques, con tolerancia a fallo simultáneo de hasta 2 discos y capacidad útil $n-2$). No se detalla el sistema de ficheros ni la política de copias de seguridad (*backup*) externas.

### Sistema de comunicaciones
La red sigue una topología jerárquica de **núcleo y agregación colapsados** en tres niveles:
1. **Capa de acceso**: Arquitectura híbrida mediante extensores de red (*Fabric Extender*, FEX) y conmutadores padre (*parent switches*):
   - Para los servidores *blade*: **20 FEX integrados** (2 por chasis en redundancia 2N), con 16 interfaces hacia servidores y 8 enlaces *uplink* SFP+ de 10 GbE cada uno.
   - Para los servidores *rack*: **6 switches FEX** de 48 puertos de 10 GbE (divididos en 2 grupos de 3 switches para redundancia) con 6 enlaces *uplink* QSFP+ de 40 GbE por unidad.
   - *Parent switches* de acceso (2U, 24 puertos de 40 GbE, soporte VXLAN y FCoE): el texto indica 4 unidades (2 para redundancia), aunque en tabla de potencia y presupuesto figuran 2. Reciben enlaces de 40 GbE (agrupando 4×10 GbE mediante adaptadores desde los FEX blade, y enlaces directos QSFP+ desde los FEX rack).
2. **Capa de agregación y núcleo colapsada**: Unificada para reducir costes mediante **2 chasis modulares de 9 slots** con módulos de 12 puertos de 40 GbE (QSFP+), módulos supervisores y **2 cortafuegos perimetrales** de nueva generación conectados a 10 GbE/40 GbE.
3. **Routers de borde**: **2 routers modulares** de alta densidad (30U, flujo de aire frontal-trasero, fuentes de alimentación N+N) con tarjetas de puertos de 40 GbE (QSFP+) conectados a la capa de núcleo/agregación y hacia el ISP.
4. **Red de gestión**: 1 switch de administración de 24 puertos conectado a la capa de acceso para aislar el tráfico de gestión en una VLAN dedicada.

### Configuración en emuladores
**No se realiza implementación ni simulación en emuladores de red.** En su lugar, la sección 2.8 describe de forma teórica las configuraciones lógicas previstas:
- **PVLAN** (VLANs privadas) para segmentar servidores y balanceadores de carga, más una VLAN dedicada de administración.
- **RSTP** (*Rapid Spanning Tree Protocol*) para evitar bucles en la topología redundante.
- **OSPF** con dos áreas y autenticación para enrutamiento interno, y **BGP** en los routers de borde hacia el ISP.
- **VRRP** para redundancia de puerta de enlace entre routers/switches de capa 3.
- **QoS** (calidad de servicio) y **balanceo de carga** en los conmutadores.
- Seguridad: agentes **IDS**, **uRPF** en routers de borde frente a ataques DoS/spoofing, y **ACL en tres niveles** de granularidad creciente (borde contra suplantación, núcleo/agregación por puertos/servicios autorizados, y acceso por sistemas/protocolos específicos).

### Armarios, canalizaciones y cableado estructurado
- **Armarios**: **10 racks de 42U** (2 m de alto × 0,8 m de ancho) con puertas perforadas.
- **Criterios de distribución interna**:
  - Los chasis *blade* (10U) se colocan en la parte inferior de cada armario debido a su elevada disipación térmica.
  - Los servidores *rack* (1U) se reparten en 6 armarios (25 en cinco armarios y 15 en el sexto), situando el FEX (1U) en la parte superior de cada uno.
  - Se reserva espacio libre en los racks sin llenarlos al 100%, alojando también 2 PDUs por armario y switches KVM en los racks de servidores.
  - Los switches de núcleo/agregación (14U) se agrupan juntos, los routers de borde (30U) ocupan armarios independientes por su tamaño, y el almacenamiento junto con los cortafuegos se ubican en otro armario.
- **Cableado**: Se detallan las cantidades de enlaces de 10 GbE y 40 GbE entre capas (incluyendo el uso de adaptadores *breakout* SFP+ a QSFP+ de 4×10 GbE a 40 GbE) y se incluye un diagrama de cableado estructurado sin redundancia. No se especifica plan de etiquetado/serigrafía de cables (solo etiquetado de armarios) ni el detalle de bandejas o canalizaciones físicas.

### Subsistema de climatización
- **Estrategia de refrigeración**: Sistema híbrido que combina **unidades de climatización de precisión** de expansión directa (impulsando aire frío por suelo técnico) con un sistema de **free cooling** (enfriadora con aprovechamiento del aire exterior, justificado mediante gráfica de temperaturas en los meses más fríos de la ubicación prevista en el sur de España).
- **Contención**: **Pasillo frío cerrado**, elegido frente al pasillo caliente cerrado porque aprovecha el suelo técnico existente sin requerir obra civil adicional para extracción de aire caliente.
- **Consignas ambientales**: Referencia a recomendaciones **ASHRAE** de 18–27 °C (proponiendo 25 °C como límite superior de seguridad) y humedad relativa entre 20% y 80%, detallando los riesgos de humedad baja (descargas electrostáticas) y alta (adhesión de polvo, pérdida de transferencia térmica, corrosión y *bigotes de zinc*).
- **Dimensionamiento y redundancia**: Partiendo de una carga IT de **190 kW** y unidades de 76,6 kW netos cada una, calculan $190 / 76,6 = 2,48$ unidades (mínimo 3). Instalan **4 unidades (redundancia N+1)** para operar a carga parcial y tolerar fallos. La unidad de *free cooling* (364 kW) no se duplica al existir el subsistema principal redundante.
- **Monitorización**: Módulo de control centralizado con capacidad para gestionar hasta 4.800 sensores ambientales (no se menciona integración SNMP).

### Subsistema eléctrico
- **Cálculo de potencia**: Tabla de consumos individuales por equipo que totaliza **187.704 W**, redondeados a **190 kW** para el dimensionamiento eléctrico y térmico. *(Nota: la tabla omite el consumo de los FEX de los chasis blade).*
- **SAI (UPS)**: Unidades de 160 kVA / 144 kW de salida. Cálculo: $190 / 144 = 1,31$ unidades (mínimo 2), instalando **4 unidades con redundancia N+1** para trabajar a menor carga. No se especifica el tiempo de autonomía de las baterías.
- **Grupo electrógeno**: **2 grupos electrógenos diésel** en redundancia de 344,5 kVA cada uno (cubren la demanda actual y permiten ampliar el CPD un 40%). Se dimensiona el combustible para **72 horas de autonomía** al 100% de carga ($89,50\text{ l/h} \times 72\text{ h} = 6.444\text{ litros}$), instalando un depósito auxiliar de acero de doble pared de **8.000 litros** (adicional al depósito integrado de 534 l).
- **Distribución en sala**: Sistema de **blindobarras (*busway*)** redundante (dos raíles por fila alimentados desde SAIs distintos) con cajas de derivación (*cofrets*) dotadas de protecciones térmica, magnética y diferencial hacia las 2 PDUs de cada armario, alimentando las fuentes redundantes de cada equipo. No se detalla monitorización SNMP eléctrica ni procedimientos específicos de mantenimiento en caliente de los SAIs.

### Subsistema de monitorización y gestión
**No cuenta con un capítulo o apartado específico** de monitorización y gestión (DCIM, inventario, alertas o métricas SNMP). Solo se mencionan de forma aislada el switch dedicado de administración con KVMs, el controlador de sensores de las unidades de climatización y la centralita electrónica del grupo electrógeno.

### Diagrama de bloques completo
**No se incluye un diagrama de bloques global** que integre hardware IT, red, almacenamiento, software, climatización y alimentación eléctrica. Se presentan diagramas parciales independientes: distribución física de salas, topología lógica de red, cableado sin redundancia, distribución en racks y arquitectura *n-Tier*.

### Presupuesto
Incluye una tabla presupuestaria (valorada en dólares con conversión total a euros) que recoge exclusivamente **partidas de equipamiento hardware**:
- Servidores finales (chasis blade, servidores blade, FEX de chasis, servidores rack).
- Almacenamiento (cabina NAS, módulos de expansión, discos duros).
- Electrónica de red y seguridad (switches FEX, *parent switches*, chasis/módulos/supervisores de núcleo-agregación, routers de borde con módulos y transceptores, switch de gestión, cortafuegos).
- Armarios rack, switches KVM, grupos electrógenos y depósito de combustible.

**Omisiones relevantes**: No presupuesta los SAIs, las unidades de climatización, el sistema *free cooling*, el pasillo frío cerrado, las blindobarras/PDUs, el sistema antiincendios, el cableado y canalizaciones, la obra civil, las licencias de software, la mano de obra ni el mantenimiento.

---

## 4. Tarea 3 — Reflexión

**No incluye apartado de Reflexión ni conclusiones.** El documento finaliza directamente tras el capítulo de Presupuesto y la Bibliografía, sin contrastar las ventajas, desventajas o compromisos del diseño propio frente a los casos del estado del arte.

---

## 5. Originalidad y temas adicionales

Como aportaciones adicionales no siempre detalladas en otros diseños básicos destacan:
- **Sistema de detección y extinción de incendios (Capítulo 6)**: Diseño dedicado basado en **agente extintor limpio gaseoso inerte** (mezcla de nitrógeno, argón y dióxido de carbono), justificando su seguridad para las personas (no tóxico, permite la respiración y no genera neblina que dificulte la evacuación), ausencia de conductividad eléctrica, no generación de residuos corrosivos y continuidad operativa de los equipos durante la descarga, detallando bombonas, válvulas, colector a ~60 bares y disparo manual/automático.
- **Distribución eléctrica mediante blindobarras (*busway*)**: Uso de raíles electrificados redundantes con *cofrets* protegidos sobre los racks en lugar de cableado eléctrico tradicional bajo suelo técnico.
- **Justificación climática local para *free cooling***: Análisis de temperaturas de los meses más fríos en la ubicación prevista para respaldar el uso de *free cooling*.
- **Referencias en el estado del arte a amenazas avanzadas**: Mención específica a la protección frente a pulsos electromagnéticos (PEM) y a sistemas de extinción hipóxicos en instalaciones subterráneas.

---

## 6. Valoración útil para preparar un nuevo trabajo

### Puntos fuertes e ideas reutilizables
- **Metodología de dimensionamiento trazable**: Las ecuaciones explícitas para calcular el número de unidades de climatización, unidades SAI y litros de combustible para 72 horas de autonomía aportan claridad y rigor cuantitativo.
- **Criterios prácticos de ubicación en rack**: Buena justificación térmica y operativa para situar los chasis *blade* en la parte inferior de los armarios de 42U, dejar espacio libre de reserva y disponer de una sala técnica previa para desembalaje.
- **Elección justificada de contención**: Argumentación clara de por qué optar por pasillo frío cerrado frente a pasillo caliente cerrado cuando se parte de un suelo técnico.
- **Inclusión del sistema antiincendios**: Incorporar un capítulo específico sobre extinción con agente limpio aporta valor añadido frente a memorias que solo cubren IT, clima y electricidad.

### Carencias o apartados flojos respecto al enunciado
- **Falta de apartados obligatorios**: Ausencia total de la **Tarea 3 (Reflexión)**, de **resumen ejecutivo**, de **glosario de acrónimos**, de **planificación temporal**, de **tabla comparativa en el Estado del Arte**, de **simulación/configuración en emuladores** y de un **subsistema de monitorización/gestión (DCIM/SNMP)**.
- **Inconsistencias internas entre capítulos**: Discrepancias en cantidades entre el texto, el cálculo de potencia y el presupuesto (p. ej., número de NAS, número de *parent switches*, omisión de los FEX *blade* en la tabla de potencia).
- **Presupuesto incompleto**: Deja fuera infraestructuras críticas ya diseñadas en la propia memoria (SAIs, climatización, *free cooling*, pasillo frío, *busway*, sistema antiincendios, obra civil, cableado, licencias y mano de obra).
- **Falta de profundidad en varios subsistemas**: No detalla virtualización/hipervisores, sistema de ficheros ni estrategia de *backup* en almacenamiento, etiquetado/canalizaciones de cableado, seguridad física/control de accesos del CPD diseñado ni un diagrama de bloques global unificado.
