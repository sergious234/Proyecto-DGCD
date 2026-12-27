# Resumen Técnico de Memoria de Proyecto: Diseño de un Centro de Procesamiento de Datos (Proyecto 4)

## 1. Estructura general y aspectos formales

La memoria consta de **58 páginas** en total (portada + 57 páginas numeradas) y se organiza en **17 capítulos** principales:

1. **Resumen** (pág. 5)
2. **Estado del arte** (págs. 6–14): tabla comparativa y características destacables.
3. **Diseño del CPD** (págs. 15–17): planos de salas técnicas, sala de servidores y sala de administración.
4. **Sistema de Procesamiento** (págs. 18–19): servidores en rack, servidores *blade* y chasis.
5. **Sistema de almacenamiento** (págs. 20–22)
6. **Sistema de comunicación** (págs. 23–28): switches de agregación, switches de acceso/extensores de matriz y routers de frontera.
7. **Sistema de climatización** (págs. 28–34): tipos, elementos de diseño, ciclo de refrigeración, problemas y solución adoptada.
8. **Sistema eléctrico** (págs. 34–37): grupo electrógeno, SAI, control eléctrico (PLC) y PDUs monitorizables.
9. **Sistema antincendios** (págs. 37–39): detección por aspiración, extinción gaseosa y central de incendios.
10. **Sistema de seguridad** (págs. 39–41): control de presencia y videovigilancia IP.
11. **Consumo eléctrico y calórico** (págs. 41–43): dimensionamiento de SAIs y equipos de refrigeración.
12. **Instalación de racks** (págs. 43–46): distribución física por armarios.
13. **Cableado estructurado** (págs. 47–48): esquema de interconexión entre armarios y topología de red.
14. **Configuración de equipos** (págs. 49–54): red (STP/VLANs), cortafuegos/ACLs y almacenamiento virtualizado.
15. **Presupuesto** (págs. 54–56): desglose por partidas y resumen por subsistemas.
16. **Conclusiones** (pág. 56)
17. **Bibliografía** (pág. 57)

### Aspectos formales
* **Resumen ejecutivo tras el índice**: Sí, incluye un apartado breve (1 página) inmediatamente después del índice general y de la tabla de ilustraciones (54 figuras en total).
* **Glosario de acrónimos**: No incluye glosario.
* **Planificación temporal**: No incluye tabla de tareas, cronograma ni diagrama de Gantt.
* **Bibliografía y fuentes**: Presenta 9 referencias al final del documento (portal de certificación Tier, fichas técnicas de equipamiento y sistemas de extinción, un proyecto académico de referencia y apuntes de la asignatura). No cita normativas técnicas de referencia en la bibliografía (como TIA-942, ASHRAE o UNE/ISO), aunque en el estado del arte se mencionan certificaciones ambientales (ISO 14001 y LEED).
* **Anexos**: No incluye anexos.

---

## 2. Tarea 1 — Estado del Arte

### Enfoque del estudio práctico
Se analizan **6 centros de procesamiento de datos reales** en operación, ordenados de mayor a menor según su nivel de certificación **Tier** del organismo de referencia internacional:
* **Dos instalaciones Tier IV**: grandes centros corporativos orientados a telecomunicaciones, servicios *cloud* masivos y banca.
* **Tres instalaciones Tier III**: un centro de telecomunicaciones de alta eficiencia ambiental, un centro de *colocation* modular por jaulas para clientes y un proveedor de servicios *cloud* y alojamiento.
* **Una instalación Tier II**: centro de un proveedor nacional especializado en *cloud computing*.

### Criterios comparados
La comparativa evalúa 14 criterios por cada centro:
1. **Certificación Tier** (Tier II, III, III Gold, IV Gold).
2. **Superficie** total y número/tamaño de salas (rango de 1.000 m² a 65.700 m²).
3. **Objetivos y casos de uso** (procesamiento masivo, *cloud computing*, operaciones bancarias, *colocation* a medida).
4. **Presupuesto** de construcción (cuando es público, incluyendo el porcentaje destinado a certificación).
5. **Capacidad de procesamiento** (servidores, procesadores, capacidad en petabytes, peticiones/operaciones diarias).
6. **Disponibilidad anual** asociada al Tier (99,995%, 99,982%, 99,741%).
7. **Eficiencia energética** (PUE entre 1,2 y 1,35, uso de *free cooling*, aljibes isotérmicos, reutilización de calor, energía solar fotovoltaica, certificaciones LEED e ISO 14001).
8. **Modularidad** (construcción por fases tipo bloque, número de salas, jaulas individuales, densidad de racks por sala).
9. **Escalabilidad** (capacidad de ampliación en salas, superficie, potencia eléctrica en MW o número de servidores).
10. **Redundancia** (2N+1 en Tier IV, N+1 en Tier III/II, replicación síncrona y centros de respaldo).
11. **Refrigeración** (*free cooling*, suelo técnico, pasillos fríos/calientes, refrigeración adiabática, unidades *in-row* por agua fría, torres de refrigeración).
12. **Energía** (niveles de potencia, grupos electrógenos, autonomía en horas, capacidad de depósitos de combustible, SAIs redundantes).
13. **Monitorización** (monitorización a nivel de rack, PDUs inteligentes en tiempo real, administración remota, centros de control con *videowall*).
14. **Seguridad** (videovigilancia, biometría avanzada, control por peso, diseño de pasillos en laberinto, cortinas ignífugas, agua nebulizada, detección de fugas, suelo elevado anti-inundaciones y sensores ambientales).

### Formato de la comparativa
No se incluye una tabla explícita de "ventajas y desventajas". En su lugar, se utiliza una **tabla comparativa matricial** (6 columnas por los centros analizados y 14 filas por criterio) complementada con una sección de **características destacables** con esquemas gráficos e imágenes reales (construcción modular por fases, esquema eléctrico 2N+1, pasillos fríos/calientes, *free cooling*, cortinas ignífugas, agua nebulizada y *videowall*).

---

## 3. Tarea 2 — Diseño del CPD

### Instalación física
* **Zonificación**: El edificio se divide en 4 zonas principales: **dos salas técnicas** (izquierda y derecha), una **sala de servidores** central (257,4 m²) y una **sala de administración**. Además, se habilita una **sala externa** al edificio para el grupo electrógeno.
* **Salas técnicas**: Ambas alojan equipos de climatización (3 unidades CRAC por sala, redundancia 2N). La sala técnica derecha concentra también el cuadro eléctrico, los 8 SAIs y las bombonas del sistema de extinción gaseosa (redundancia N+1).
* **Sala de servidores**: Alberga **20 racks** dispuestos en **4 filas de 5 racks**, agrupadas por pares con cerramiento para conformar pasillos fríos y calientes. El aire frío se impulsa mediante **suelo técnico**, mientras que las acometidas eléctricas (desde la sala técnica derecha) y de red (desde los armarios de proveedores en la sala de administración) acceden por la parte superior (techo/paredes). Todos los racks cuentan con redundancia 2N eléctrica y de red.
* **Sala de administración**: Alberga los puestos de control de los administradores y los dos armarios de los proveedores de Internet (ISP), con alimentación protegida desde la sala técnica y enlace de red hacia el rack de comunicaciones.

### Sistema de procesamiento
* **Parque de servidores**: Total de **300 servidores físicos**, divididos en **140 servidores en formato rack (1U)** y **160 servidores en formato *blade*** alojados en **10 chasis *blade*** (16 servidores por chasis; 10U por chasis).
* **Especificaciones homogéneas**: Todos los servidores incorporan doble procesador de 10 núcleos (20 hilos por procesador, 2,2–3,1 GHz) y 32 GB de RAM en doble canal.
* **Conectividad y alimentación**:
  * Los servidores en rack disponen de 2 fuentes de alimentación redundantes de 750 W y 3 interfaces Ethernet de 1 Gbps, conectándose a switches de acceso en cada rack.
  * Cada chasis *blade* integra 4 fuentes de alimentación de 2.700 W (2 bastan para alimentar los 16 *blades* de ~250 W cada uno, logrando redundancia 2N) y 2 extensores de matriz integrados.
* **Virtualización**: Se contempla el uso de un hipervisor de tipo 1 en la configuración de almacenamiento compartido (pools de servidores), aunque no se realiza un dimensionamiento de máquinas virtuales ni de cargas de trabajo.

### Sistema de almacenamiento
* **Arquitectura**: Red de área de almacenamiento (**SAN**) basada en bloques (SCSI) utilizando el protocolo **FCoE** (*Fibre Channel over Ethernet*) para converger el tráfico de datos y almacenamiento sobre la misma infraestructura Ethernet hacia los switches de agregación.
* **Capacidad física y niveles RAID**: 240 discos duros SAS de 4 TB cada uno, instalados en 4 cabinas de expansión apilables de 60 bahías, agrupadas por pares (120 discos por par). En cada par de cabinas se configura **RAID 5** sobre 5 unidades lógicas (20% de sobrecarga por paridad) y entre ambos pares se aplica **RAID 1** (espejo).
  * **Cálculo de capacidad neta**: `240 discos × 4 TB × 0,8 / 2 = 384 TB` netos.
* **Gestión en virtualización**: El almacenamiento compartido se presenta al hipervisor mediante gestores de volúmenes lógicos (**LVM**) sobre FCoE a través de repositorios compartidos (abstracciones de discos virtuales y conectores de bloque físicos/virtuales), descartando integraciones propietarias de cabina por requerimientos de licencia.

### Sistema de comunicaciones
* **Medios**: Priorización de **fibra óptica** en todo el núcleo y acceso por menor latencia, mayor ancho de banda y alcance.
* **Topología en dos capas** (agregación/núcleo colapsado + capa de acceso/extensión):
  * **Agregación / núcleo colapsado**: 2 switches de altas prestaciones con 48 puertos SFP+ de 10 GbE (16 puertos unificados con soporte FCoE) y 6 puertos QSFP+ de 40 GbE, con alimentación y ventilación redundantes, soporte VLAN, PVRST, MVR y SNMP v1/v2/v3.
  * **Acceso para servidores rack**: 28 switches de acceso/extensión (2 por cada uno de los 14 racks) con puertos de hasta 16 Gbps, alimentación redundante, soporte VSAN, QoS, Port Channels y encapsulación **VN-Tag** para virtualizar las interfaces hacia los switches de agregación.
  * **Acceso para servidores *blade***: 20 extensores de matriz (2 por cada uno de los 10 chasis) con 16 puertos internos 1/10GBASE-KR y 8 puertos externos SFP+ de 10 GbE sobre FCoE, integrados lógicamente con los switches de agregación mediante VN-Tag.
  * **Frontera**: 2 routers redundantes de alta capacidad (1,08 Tbps de conmutación) con módulos de expansión y transceptores de fibra óptica de 10 GbE.

### Configuración en emuladores y equipos
No se emplea un emulador gráfico de red, sino que se detalla la configuración lógica mediante comandos de consola:
* **Capa 2 (STP y VLANs)**: Topología en bucle (*loop-based*) con **Spanning Tree (STP)** y **120 VLANs activas** para facilitar la movilidad y ampliación de servidores entre racks. Se calculan analíticamente:
  * **Puertos lógicos activos por switch de agregación**: `48 enlaces troncales × 120 VLANs = 5.760 puertos lógicos activos`.
  * **Puertos virtuales por tarjeta de puertos**: `24 puertos troncales × 120 VLANs = 2.880 puertos virtuales` por tarjeta (`5.760` en total para las 2 tarjetas de cada switch).
* **Seguridad perimetral (Firewall y ACLs)**: Arquitectura en dos capas que combina un **Stateful Firewall** (seguimiento de tabla de estados TCP/UDP frente a suplantación, paquetes malformados y ataques DDoS/SYN flood) con **ACLs multinivel** en los routers frontera:
  * Reglas *antispoofing* de entrada/salida (denegación de rangos IP privados/reservados).
  * ACLs de filtrado por servicio (permitiendo ICMP, tráfico TCP establecido, HTTP, SMTP, DNS, NTP y puertos altos).
  * Mención a la autenticación de rutas con el ISP.

### Armarios, canalizaciones y cableado estructurado
* **Dimensionamiento de racks**: 20 racks de **42U** (800 × 1.000 mm):
  * **1 rack de comunicaciones y almacenamiento**: 2 routers frontera, 2 switches de agregación y 4 cabinas de almacenamiento (con espacio libre para crecimiento).
  * **5 racks de servidores *blade***: 2 chasis de 10U por rack (capacidad máxima de hasta 4 chasis por rack).
  * **14 racks de servidores rack**: 10 servidores de 1U + 2 switches de acceso por rack (dejan ~30U libres por rack para futuras ampliaciones).
* **Gestión térmica y eléctrica en rack**: Todas las unidades libres se cubren con **paneles ciegos** (chapas atornilladas) para evitar recirculación de aire, y cada armario incorpora **2 PDUs** (redundancia 2N).
* **Canalizaciones y esquema**: Se definen pasillos fríos de 1,0–1,2 m y calientes de 0,8–1,0 m, y se incluye un **esquema gráfico de cableado estructurado** (vista trasera de armarios) con código de colores y conteo de enlaces hacia el rack de comunicaciones. No se especifican normas de etiquetado/serigrafía ni categorías exactas de cableado.

### Subsistema de climatización
* **Estrategia**: Revisión teórica de falso suelo, climatización *In-Row* y cerramiento de pasillos (mencionando ahorros energéticos y mejora de PUE), ciclo frigorífico e ineficiencias por flujos de *bypass* y recirculación. Se adopta **cerramiento de pasillo frío/caliente con impulsión por suelo técnico**.
* **Cálculo de cargas térmicas**: Se consideran edificio de nueva construcción en clima cálido, 257,4 m², ausencia de ventanas, iluminación fluorescente (~20 W/m²), 2 técnicos (~100 W/persona), pérdidas de distribución eléctrica (5% de la carga TI) y carga TI (~110 kW), resultando una necesidad térmica aproximada de **125 kW**.
* **Equipamiento y redundancia**: **6 unidades CRAC de 50 kW** cada una (bastarían 3 unidades para cubrir 125 kW; se duplican para lograr redundancia **2N**, 3 por cada sala técnica operando al 50% de capacidad) junto con **2 enfriadoras (*chillers*)** exteriores de 241 kW.
* **Aspectos omitidos**: No se especifican consignas numéricas de temperatura y humedad (ni referencia a rangos ASHRAE) ni se detalla la monitorización SNMP de los equipos de climatización.

### Subsistema eléctrico
* **Cálculo de potencia TI**: Suma de consumos máximos por equipo:
  * 140 servidores rack (250 W/ud): 35.000 W
  * 10 chasis *blade* (5.400 W/ud): 54.000 W
  * 4 cabinas de almacenamiento (4.000 W/ud): 16.000 W
  * 2 switches de agregación (400 W/ud): 800 W
  * 28 switches de acceso (60 W/ud): 1.680 W
  * 2 routers de frontera (1.070 W/ud): 2.140 W
  * **Total**: **109.620 W (~110 kW)**.
* **SAIs y autonomía**: Objetivo de 10 minutos de respaldo. Se seleccionan **8 SAIs** de 2.700 W con tarjeta de comunicación SNMP/email/SMS y doble puerto RJ45 (redundancia N+1 sobre 7 unidades calculadas mediante regla de tres directa). *(Nota: el cálculo confunde potencia instantánea en W con energía almacenada en Wh, como se detalla en el bloque 6).*
* **Grupo electrógeno**: Grupo diésel insonorizado en sala externa de **350 kVA (280 kW máx.)**, con consumo de 94 L/h a plena carga y depósito de doble pared de **15.000 litros** (~1 semana de autonomía).
* **Control y distribución**: **Autómata programable (PLC)** con interfaz Ethernet y servidor web para supervisión eléctrica y tiempos de arranque, y **40 PDUs monitorizables** (2 por rack, 24 tomas, 30 A) con pantalla LCD (amperaje, voltaje, potencia, factor de potencia, temperatura y humedad) y módulos IP para gestión remota en cascada vía web.

### Subsistema de monitorización y gestión
* No se diseña una plataforma DCIM unificada ni un sistema centralizado de inventario y monitorización de servidores.
* La monitorización se plantea de forma **distribuida por subsistemas**: gestión web en cascada de PDUs, tarjetas SNMP/email/SMS en los SAIs, servidor web del PLC eléctrico, central de incendios, software Wi-Fi de control de presencia y aplicación remota para cámaras IP con alertas por movimiento.

### Diagrama de bloques completo
* No existe un diagrama de bloques único que integre hardware y software de forma global. En su lugar, se aportan planos físicos independientes (Ilustración 10), esquemas de interconexión parcial FEX–agregación–almacenamiento, el esquema de cableado estructurado entre armarios y un diagrama de topología de red.

### Presupuesto
* Se presenta una tabla detallada con precios unitarios, cantidades, totales con IVA incluido y un resumen por 7 categorías de sistemas, alcanzando un **total de ~2,01 millones de euros** (siendo servidores ~56% y almacenamiento ~23% del total).
* **Partidas incluidas**: Racks, PDUs y accesorios/cables IEC, detección y extinción de incendios, control de acceso y cámaras IP, servidores rack y *blade*, chasis, cabinas y discos, SAIs y módulos SNMP, enfriadoras y CRACs, routers y switches, grupo electrógeno, depósito de combustible y PLC.
* **Partidas omitidas**: Obra civil, suelo técnico, cerramientos de pasillos, canalizaciones, cableado de red y fibra óptica, licencias de software (hipervisor, sistemas operativos), mano de obra de instalación y costes de mantenimiento/operación.

---

## 4. Tarea 3 — Reflexión

* No incluye un capítulo específico de reflexión ni una matriz de ventajas y desventajas del diseño propio frente a los centros del estado del arte.
* En el capítulo 16 (**Conclusiones**), se realiza una valoración cualitativa de los retos encontrados al diseñar un CPD desde cero: la complejidad de dimensionar la climatización sin disparar el consumo eléctrico, la necesidad de proteger físicamente las instalaciones frente a accesos no autorizados y la importancia de combinar detección temprana con extinción gaseosa inocua que permita mantener la continuidad del servicio durante una incidencia.

---

## 5. Originalidad y temas adicionales

* **Sistema contra incendios de altas prestaciones**: Combinación de detección precoz por aspiración láser (alta sensibilidad para evitar falsas alarmas y descargas innecesarias) con extinción seca mediante agente gaseoso limpio no conductor y respetuoso con el medio ambiente, gobernado por una central de incendios de dos zonas.
* **Seguridad física multicapa**: Control de presencia biométrico (huella dactilar) + RFID + contraseña distribuido en 4 puntos de acceso independientes (acceso general, sala de servidores, sala técnica y sala de refrigeración), complementado con 5 cámaras IP inalámbricas con visión nocturna y detección de movimiento.
* **Automatización eléctrica con PLC**: Uso de un autómata programable industrial con reloj astronómico y servidor web para supervisar el cuadro eléctrico y el arranque del grupo electrógeno.
* **Detalle de configuración lógica de red**: Cálculo analítico de instancias STP (puertos lógicos activos y virtuales) y definición explícita de ACLs *antispoofing* y filtrado de servicios en frontera.

---

## 6. Valoración útil para preparar un nuevo trabajo

### Puntos fuertes e ideas reutilizables
* **Visualización física de racks y cableado**: Muy claros los diagramas frontales de ocupación por U en cada tipo de rack y el esquema trasero de cableado estructurado con conteo de enlaces.
* **Previsión de escalabilidad física**: Dejar espacio libre abundante en racks (especialmente en los de servidores rack y *blade*) cubierto con paneles ciegos para mantener la eficiencia térmica.
* **Cobertura de subsistemas de seguridad y protección**: Incorporar detección por aspiración, gas limpio, control biométrico por zonas y CCTV aporta un nivel de realismo elevado respecto a proyectos centrados solo en TI.
* **Cálculo de capacidad neta RAID y de instancias STP**: Buenos ejemplos de justificación numérica en almacenamiento (RAID 5 + RAID 1) y conmutación de capa 2.

### Carencias y puntos débiles a evitar
* **Error metodológico en el dimensionamiento de SAIs**: Se calcula la autonomía dividiendo la potencia del SAI (2.700 W) entre la potencia total del CPD (110.000 W) multiplicada por 60 minutos, tratando los vatios (W) como si fueran vatios-hora (Wh). Además, 8 SAIs de 2.700 W solo aportan 21,6 kW de potencia máxima simultánea, por lo que serían incapaces de alimentar una carga de 110 kW (se requerirían SAIs modulares trifásicos de >120 kVA o baterías dimensionadas en kWh).
* **Inconsistencias menores**: En almacenamiento se mencionan "200 discos" en un párrafo y luego se calculan correctamente "240" (4 × 60). En pasillos se indica cableado de potencia en pasillo frío y datos en caliente, cuando los planos indican acometida superior y la buena práctica separa vías de datos y potencia.
* **Presupuesto incompleto**: Falta contemplar obra civil, suelo técnico, cerramiento de pasillos, cableado estructurado de red/fibra, licencias de virtualización/SO, mano de obra y mantenimiento.
* **Ausencias formales y técnicas**: Faltan glosario de acrónimos, planificación temporal (Gantt), consignas térmicas/humedad (ASHRAE), estimación de PUE del diseño propio, referencias normativas (TIA-942, ISO, UNE), una plataforma centralizada de monitorización (DCIM) y una reflexión comparativa estructurada frente al estado del arte.
