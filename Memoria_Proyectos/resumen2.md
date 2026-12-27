# Resumen técnico de memoria de diseño de CPD (Proyecto 2)

---

## 1. Estructura general y aspectos formales

El documento (42 páginas en total, 39 páginas numeradas de contenido más portada e índice) presenta una estructura académica concisa dividida en **7 capítulos principales**:

1. **Introducción**: contextualización del proyecto, requisitos de partida (basados en el pliego de condiciones de una entidad universitaria que demanda soporte para 300 servidores) y guía de lectura de los capítulos.
2. **Estado del arte**: definición de CPD, requisitos lógicos según TIA-942, evolución histórica (desde grandes computadores centrales hasta virtualización, computación en la nube y consolidación), problemática de disponibilidad y certificaciones Tier, y estudio comparativo de 8 CPDs reales.
3. **Memoria técnica**: solución propuesta, descripción de componentes por subsistema, pliego de condiciones técnicas, topología lógica de red y listado de protocolos/configuraciones por capa y equipo.
4. **Planos y esquemas**: distribución espacial en cuatro salas, dimensiones, etiquetado de racks, distribución interna de equipos y etiquetado de dispositivos (con mención a un directorio externo de modelos 3D).
5. **Presupuestos**: desglose económico por subsistemas (cómputo/almacenamiento, prevención y extinción de incendios, seguridad, refrigeración y alimentación) y presupuesto final con y sin IVA.
6. **Conclusiones**: valoración general del aprendizaje y de la complejidad práctica del diseño.
7. **Bibliografía**: 37 referencias numeradas.

**Aspectos formales específicos:**
- **Resumen ejecutivo tras el índice**: **No incluye** resumen ejecutivo ni *abstract* tras el índice; pasa directamente al capítulo 1 de Introducción.
- **Glosario de acrónimos**: **No incluye** glosario de acrónimos ni tabla de figuras/cuadros.
- **Planificación temporal**: **No incluye** cronograma, diagrama de Gantt ni tabla de tareas/fechas de ejecución del proyecto.
- **Bibliografía y fuentes oficiales**: mezcla 2 trabajos académicos previos, documentación divulgativa sobre niveles Tier, fichas/artículos de 8 CPDs reales, 24 referencias a fichas técnicas/comerciales de equipamiento y licencias, y apuntes de la asignatura. Carece de citas directas a estándares oficiales completos (más allá de mencionar TIA-942 y Uptime Institute en el texto).
- **Anexos**: **No incluye** anexos dentro del PDF (únicamente hace referencia a una carpeta externa denominada `modelo` con vistas 3D generadas mediante software de modelado 3D).

---

## 2. Tarea 1 — Estado del Arte

### Enfoque del estudio de centros de datos reales
Tras un repaso teórico (definición de CPD, evolución desde *mainframes*, minicomputadores, computación paralela/distribuida, clústeres, virtualización y modelos IaaS/PaaS/SaaS, costes por minuto de caída y niveles de disponibilidad en "nueves" y niveles Tier I–IV), el documento aborda la actualidad práctica analizando **8 centros de datos reales** de distintos sectores y geografías:
- Un centro corporativo bancario (Tier IV).
- Varios proveedores comerciales de alojamiento, nube y *colocation* (Tier II, Tier III y Tier IV).
- Un centro gubernamental europeo (Tier III).

### Criterios comparados
Los autores definen explícitamente **9 criterios de análisis**:
1. Clasificación Tier (Tier II, Tier III, Tier IV).
2. Capacidad de procesamiento (en algún caso expresada en operaciones diarias, aunque en la mayoría queda vacía).
3. Dimensiones ($m^2$).
4. Redundancia (N+1, 2N, 4N).
5. Integración de sistemas.
6. Refrigeración (agua fría, gas frío, sistemas HVAC, *free cooling*, depósitos de inercia térmica).
7. Monitorización (software propio o remoto para red, consumo, temperatura, seguridad y SAI).
8. Seguridad (control de acceso biométrico/RFID/contraseña, CCTV, vigilancia 24x7x365, detección precoz de humo por aspiración, extinción por gas inerte/nitrógeno/agua nebulizada, protección sísmica, planta fotovoltaica).
9. Coste (solo completado en 1 de los 8 casos).

*Nota*: No se comparan explícitamente los criterios de **modularidad** ni **escalabilidad** en las tablas comparativas.

### Formato de las tablas comparativas
- La comparativa se presenta dividida en **tres tablas secuenciales** (Cuadros 2.2, 2.3 y 2.4) que reparten las 9 columnas entre los 8 centros analizados.
- **No incluye** una tabla de ventajas y desventajas por tipo de centro o tecnología, y numerosas celdas quedan en blanco por falta de datos públicos.

---

## 3. Tarea 2 — Diseño del CPD

### Instalación física
- **Dimensiones y distribución**: planta rectangular de **26 m × 6 m (156 m²)** dividida en **4 salas** dispuestas de izquierda a derecha:
  1. Sala técnica 1 (3 m de ancho): alberga módulos de refrigeración y SAI.
  2. Cuarto de cómputo (15,25 m de ancho): contiene 2 filas centrales de racks (separadas y orientadas hacia el centro para facilitar futuras ampliaciones).
  3. Sala técnica 2 (4 m de ancho): alberga módulos de refrigeración, SAI y el sistema de extinción de incendios (cilindros de gas y panel controlador).
  4. Sala de operadores y monitorización (3 m de ancho): centraliza la supervisión y la entrada del cableado principal al CPD.
- **Desviaciones justificadas respecto a TIA-942**: por limitaciones de espacio, se unifican en la sala de cómputo el área de distribución principal (MDA) y el área de distribución de equipos (EDA), y se unifican en una sola estancia la sala de operadores y el cuarto de monitorización.
- **Conducción de aire y ubicación de infraestructura**: se emplea **falso suelo configurable** para impulsar aire frío hacia la sala cerrada de cómputo y rejillas en la parte superior/falso techo para extraer el aire caliente. El grupo electrógeno se ubica en el exterior del edificio en cabina cerrada.

### Sistema de procesamiento
- **Enfoque de cómputo y virtualización**: el pliego exige dar soporte a 300 servidores. Para reducir espacio físico, consumo y mejorar la escalabilidad, se opta por **virtualización sobre servidores *blade***: se despliegan **144 servidores *blade*** repartidos en **8 chasis** (18 *blades* de media U por cada chasis de 10U) para consolidar y virtualizar los 300 servidores requeridos.
- **Criterios de dimensionamiento**: cada servidor cuenta con doble procesador multinúcleo de arquitectura de servidor y soporte de conectividad a 10 Gbps hacia la red de acceso. Se contempla migración en vivo de máquinas virtuales entre anfitriones físicos para balancear la carga sin interrumpir las aplicaciones. No se detallan cálculos de vCPU, memoria RAM total ni ratios de consolidación.

### Sistema de almacenamiento
- **Arquitectura**: se selecciona almacenamiento en red de bloques (**SAN**) frente a NAS (descartado por mayor latencia al trabajar a nivel de ficheros) y frente a DAS (descartado por considerarse obsoleto, de alto acoplamiento y baja eficiencia).
- **Redundancia y prestaciones**: cabina de almacenamiento de **9,6 TB** de capacidad, **256 GB de caché**, hasta **50.000 IOPS**, conectividad iSCSI a **10 Gbps** sobre red convergente, redundancia interna de componentes y cifrado de datos de 256 bits.
- **Protección y RAID**: implementa un esquema de **replicación distribuida en clúster** (donde, ante el fallo de un disco, la reconstrucción y las operaciones de E/S se reparten entre todos los discos del clúster), funcionamiento síncrono/asíncrono en tiempo real y copia de seguridad integrada hacia la nube. No se especifica el sistema de ficheros ni políticas detalladas de retención/RPO/RTO.

### Sistema de comunicaciones
- **Topología**: arquitectura de **red convergente de 3 capas** con **núcleo y agregación colapsados**:
  1. **Capa de acceso**: 8 switches extensores de matriz (combinando ventajas *Top-of-Rack* y *End-of-Row*), con 32 interfaces SFP+ de 10 Gbps y 8 enlaces ascendentes de 10 Gbps.
  2. **Capa de núcleo/agregación colapsada**: 2 switches de capa 3 con puertos QSFP+ a 40 Gbps (capacidad de conmutación de hasta 1,92 Tbps), que interconectan los extensores de acceso, la cabina SAN y los routers de borde.
  3. **Capa de perímetro/borde**: 2 routers de borde con enlaces agregados de hasta 40 Gbps hacia la red externa/Internet.
- **Redundancia, medios y conectores**: conexión *Dual-Homed* con agregación de enlaces (LACP / *Port-Channel*). Uso de cables ópticos activos **QSFP+ (40 Gbps) desdoblados a 4×SFP+ (10 Gbps)** para unir núcleo con acceso y SAN, y cables **SFP+ (10 Gbps)** entre chasis *blade* y capa de acceso.

### Configuración en emuladores
- No se incluyen ficheros ni capturas de configuración CLI paso a paso, pero sí un **esquema de topología lógica en simulador de red** (Figura 3.19) y una **lista de protocolos y parámetros a configurar** por tipo de dispositivo:
  - **Núcleo/agregación**: mapeo de puertos entre switch padre y extensor (interfaces LIF/VIF), enrutamiento entre VLANs (`ip routing` e interfaces virtuales de VLAN), **OSPF** para descubrimiento de rutas, **VRRP** para redundancia de puerta de enlace, balanceo de carga con persistencia por IP origen y *Stateful Failover* en modo *Dispatch*, cortafuegos, módulo de descarga SSL (*SSL offloader*) y **SNMP**.
  - **Acceso**: topología *Dual-Homed* con asignación estática de enlaces ascendentes, puertos en modo *access* (servidores) y *trunk* (enlaces troncales), **RSTP** con protección contra BPDUs y puertos de borde (*edge ports*), seguridad de puerto, listas de control de acceso (**ACL**) y **SNMP**.
  - **Routers de borde**: **VRRP** (justificado frente a protocolos propietarios de primer salto por permitir balanceo activo-activo hacia Internet), **OSPF** y **SNMP**.
  - **Servidores y almacenamiento**: conectividad *Dual-Homed*, **iSCSI** sobre red convergente y **SNMP**.

### Armarios, canalizaciones y cableado estructurado
- **Dimensionamiento de racks**: **6 armarios de 42U** (750 mm de ancho, puertas doble delantera y simple trasera ventiladas) organizados en **2 filas (A y B) de 3 racks**:
  - Racks laterales (A2, A3, B2, B3): 2 chasis *blade* (20U) + 2 switches de acceso (2U), dejando 20U libres para crecimiento.
  - Rack central A1: 2 routers de borde y 2 switches de capa 3 (con espacio libre).
  - Rack central B1: cabina de almacenamiento SAN (1U).
- **Etiquetado**: nomenclatura normalizada por fila y posición (`A1`, `A2`, `A3`, `B1`, `B2`, `B3`, siendo `1` el centro, pares a la derecha e impares a la izquierda). Los equipos se etiquetan añadiendo `E` + número secuencial desde el suelo técnico hacia arriba (ej. `A2E1`).
- **Canalizaciones**: se menciona la distribución de tuberías por falso techo (para detección de humos) y falso suelo (para climatización), así como la entrada del cableado principal desde la sala de operadores, aunque **no se detallan bandejas, canalizaciones eléctricas/datos separadas ni esquemas de cableado estructurado**.

### Subsistema de climatización
- **Estrategia de refrigeración**: sistema de **enfriamiento evaporativo indirecto/adiabático** que aprovecha la humedad ambiental de la ubicación geográfica del CPD, reduciendo consumo eléctrico y emisiones de $CO_2$ (estimado en un 10 % menos frente a soluciones convencionales).
- **Distribución de aire**: inyección de aire frío a través de **falso suelo configurable** hacia la sala de cómputo cerrada y retorno/extracción de aire caliente por rejillas superiores.
- **Redundancia y escalabilidad**: configuración **2N** con **4 módulos de refrigeración** (2 unidades en cada una de las 2 salas técnicas).
- **Carencias**: no se especifican consignas concretas de temperatura/humedad (ASHRAE), cálculos de carga térmica (BTU/frigorías), ni monitorización SNMP específica del sistema HVAC.

### Subsistema eléctrico
- **Cálculo de potencia**: se estima una carga del CPD de **70,2 kW**, dimensionando el SAI para soportar dicha carga durante **15 minutos** de autonomía ($\text{Capacidad} = 15\text{ min} \times \frac{70,2\text{ kW}}{60\text{ min}} = 17,55\text{ kW} \approx 18\text{ kW}$, aunque en el cálculo mezclan potencia activa kW con energía kWh).
- **Arquitectura y redundancia**:
  - **2 PDUs inteligentes por rack** (una a cada lado, con 8 tomas cada una y monitorización TCP/IP) para alimentación redundante 2N.
  - **2 SAIs de 18 kW** (uno por sala técnica, redundancia 2N).
  - **1 grupo electrógeno diésel exterior** en cabina cerrada (referenciado como de 80 kW/h en la memoria técnica y 90 kW en el presupuesto, con autonomía inicial de ~1 hora ampliable según capacidad del depósito).
- **Carencias**: no se detalla cuadro eléctrico general, protecciones magnetotérmicas/diferenciales, mantenimiento/ampliaciones en caliente ni monitorización SNMP detallada del grupo electrógeno.

### Subsistema de monitorización y gestión
- **Enfoque**: se menciona la habilitación de **SNMP** en todos los equipos de red (núcleo, acceso, borde), servidores, cabina de almacenamiento y PDUs inteligentes con interfaz TCP/IP, así como la centralización en una **sala de operadores y monitorización** (y referencia a control remoto mediante aplicación móvil).
- **Carencias**: **no se selecciona ni diseña una plataforma DCIM o herramienta de monitorización concreta** (ni inventario automatizado, umbrales de alertas o métricas/KPIs como PUE).

### Diagrama de bloques completo
- **No existe** un diagrama de bloques único que integre todos los subsistemas físicos (eléctrico, clima, incendios, seguridad) y lógicos (red, cómputo, almacenamiento, gestión). Se presentan por separado la topología lógica de red (Figura 3.19), el plano arquitectónico (Figura 4.1) y los diagramas de alzado/etiquetado de racks (Figuras 4.3 y 4.4).

### Presupuesto
- Se desglosa en **5 partidas de equipamiento y consumibles** (sin incluir IVA en los parciales, añadiendo el 21 % de IVA al final, y excluyendo explícitamente el transporte):
  1. **Sistema de cómputo y almacenamiento**: racks (chasis y puertas), switches de acceso y núcleo, routers de borde, cableado óptico, licencias de red (capa 3 y virtualización de fibra), chasis y servidores *blade*, cabina SAN y consumibles.
  2. **Sistema de prevención y extinción de incendios**: panel controlador, detector precoz por aspiración, detector estándar, 6 cilindros de agente extintor gaseoso y tuberías/consumibles.
  3. **Sistema de seguridad**: sistema de videovigilancia (grabador y 4 cámaras) y 4 lectores biométricos/tarjeta con controladora.
  4. **Sistema de refrigeración**: 4 módulos de climatización evaporativa y tuberías/control.
  5. **Sistema de alimentación**: 6 PDUs inteligentes, 2 SAIs y 1 grupo electrógeno.
- **Partidas ausentes**: no se incluyen costes de **obra civil/adecuación de salas** (falso suelo, falso techo, tabiquería, pintura), **mano de obra e instalación**, **licencias de software de virtualización/gestión**, ni **mantenimiento anual/OPEX**. *(Nota: además hay una pequeña inconsistencia aritmética entre la suma parcial de la tabla de cómputo y la cifra trasladada al resumen final).*

---

## 4. Tarea 3 — Reflexión

- **Planteamiento del documento**: el capítulo 6 (*Conclusiones*) se centra casi exclusivamente en una **valoración académica y formativa** (qué han aprendido los autores con el proyecto y su capacitación profesional para diseñar o ampliar un CPD).
- **Frente al estado del arte**: **no realiza** una comparativa crítica ni una tabla de ventajas y desventajas de la solución diseñada frente a los 8 CPDs reales analizados en el estado del arte, ni justifica el nivel Tier resultante de su propio diseño (por ejemplo, la redundancia 2N en clima/SAI frente a un único grupo electrógeno o un único enlace de almacenamiento SAN).

---

## 5. Originalidad y temas adicionales

Aunque es una memoria breve, aporta varios elementos prácticos y normativos interesantes:
- **Seguridad física y control de accesos**: diseño completo de videovigilancia (cámaras orientadas a cada acceso) y control biométrico/tarjeta en todas las puertas de las 4 salas.
- **Detección precoz y extinción automática de incendios**: cálculo volumétrico explícito de la sala ($468\text{ m}^3$) para dimensionar las 6 botellas de 80 L de agente extintor gaseoso inerte (IG-541), combinado con detección precoz por aspiración mediante red de tuberías en falso techo.
- **Eficiencia energética y sostenibilidad**: selección de climatización evaporativa adaptada al clima húmedo local, destacando el menor consumo eléctrico y la reducción estimada del 10 % en emisiones de $CO_2$.
- **Etiquetado normalizado de racks y equipos** y generación de un **modelo 3D** del CPD como material complementario.
- **Justificación explícita de desviaciones respecto a TIA-942** por restricciones de superficie disponible.

---

## 6. Valoración útil para preparar un nuevo trabajo

### Puntos fuertes e ideas reutilizables
- **Claridad y síntesis**: memoria muy directa, fácil de leer y bien estructurada en planos de distribución, alzado de racks y etiquetado normalizado (`Fila + Posición + E + Unidad`).
- **Cálculo volumétrico de extinción de incendios**: buen ejemplo práctico de cómo justificar el número de cilindros de gas a partir del volumen de la sala.
- **Desglose presupuestario por subsistemas** incluyendo **licencias de red** (a menudo olvidadas en proyectos académicos) y consumibles.
- **Justificación de arquitectura de red**: uso de extensores de matriz y núcleo colapsado para simplificar cableado y escalabilidad en CPDs de tamaño medio.

### Carencias y apartados flojos respecto a un enunciado completo
- **Ausencia de elementos formales clave**: faltan resumen ejecutivo, glosario de acrónimos y planificación temporal (Gantt/cronograma).
- **Falta de cálculos justificativos**: no hay dimensionamiento de cómputo (vCPU/RAM/IOPS por máquina virtual), ni cálculo de carga térmica para climatización, ni desglose eléctrico por rack/fase (y existe confusión entre kW y kWh en el cálculo del SAI).
- **Monitorización y gestión incompletas**: se limita a mencionar SNMP, sin definir herramienta DCIM, inventario, alertas ni métricas (PUE).
- **Sin diagrama de bloques global** que integre todos los subsistemas.
- **Presupuesto incompleto**: omite obra civil, mano de obra, licencias de hipervisor/virtualización y costes de mantenimiento, además de presentar discrepancias entre subtotales y tabla final.
- **Conclusiones poco técnicas**: no evalúa la solución frente al estado del arte (ventajas, desventajas, nivel Tier real alcanzado ni plan de mantenimiento/continuidad de negocio).
