# Resumen General de Proyectos de Diseño de CPD (Proyectos 1 a 5)

Este documento consolida de forma general y **sin nombres de marcas, fabricantes ni dispositivos comerciales** los enfoques, metodologías, arquitecturas, puntos comunes, variantes y carencias detectadas en las cinco memorias de años anteriores (`Proyecto1.pdf` a `Proyecto5.pdf`), tomando como referencia los requisitos de `ENUNCIADO.pdf`.

---

## 1. Visión global y patrones comunes

El análisis conjunto de los cinco proyectos muestra un patrón muy claro sobre cómo se suele abordar la asignatura en años anteriores:

* **Fuerte enfoque en infraestructura TI y red**, con especial detalle en servidores *blade*/rack, almacenamiento SAN/NAS, topologías jerárquicas (núcleo colapsado o *n-Tier*) y dimensionamiento de armarios.
* **Cobertura desigual de los aspectos formales y transversales del enunciado**: casi todos los proyectos descuidan el glosario de acrónimos, la planificación temporal (tabla de tareas/fechas), el diagrama de bloques global unificado, la tabla comparativa de ventajas/desventajas del estado del arte y la reflexión crítica final (Tarea 3).
* **Aportaciones de valor añadido (originalidad)** muy centradas en **seguridad física** (biometría, CCTV), **protección contra incendios** (detección precoz por aspiración y extinción por agente gaseoso limpio) y **automatización/distribución eléctrica** (PLC, blindobarras).
* **Presupuestos parciales**: en la mayoría de los casos se presupuestan los equipos principales de TI, red y parte de la infraestructura física, pero se omiten partidas críticas como obra civil, cableado/canalizaciones, licencias de software, mano de obra y mantenimiento.

---

## 2. Tabla comparativa general (Proyectos 1 a 5)

| Aspecto / Requisito | Proyecto 1 | Proyecto 2 | Proyecto 3 | Proyecto 4 | Proyecto 5 |
| :--- | :---: | :---: | :---: | :---: | :---: |
| **Resumen ejecutivo tras índice** | No | No | Sí (previo al índice) | Sí | No |
| **Glosario de acrónimos** | No | No | No | No | No (solo notas al pie) |
| **Planificación temporal** | No | No | No | No | No |
| **Anexos** | No | No (menciona carpeta 3D externa) | No | No | No |
| **Estado del arte: tabla comparativa** | No (solo narrativa) | Sí (3 tablas de criterios, sin ventajas/desventajas) | No (solo narrativa) | Sí (matriz de 14 criterios, sin ventajas/desventajas) | No (solo narrativa) |
| **Clasificación / enfoque Tier** | Autoevaluado como Tier II | No clasificado explícitamente | No clasificado explícitamente | No clasificado explícitamente | No clasificado explícitamente |
| **Procesamiento (enfoque)** | 100% *blade* (96 nodos) + virtualización + cloud IaaS | 100% *blade* (144 nodos) para consolidar 300 servidores | Híbrido: *blade* (14 nodos) + servidores rack 2U | Híbrido: *blade* (160) + rack 1U (140) = 300 físicos | Híbrido: *blade* (160) + rack 1U (140) = 300 físicos |
| **Almacenamiento** | SAN (SAS, RAID 5 + RAID 1, LVM) | SAN (iSCSI 10G, replicación distribuida) | SAN (Fibre Channel, RAID 6, doble cabina) | SAN (FCoE, RAID 5 + RAID 1, LVM) | NAS (10G/40G, RAID 6 + expansiones) |
| **Arquitectura de red** | Núcleo colapsado (10G fibra) | 3 capas con núcleo/agregación colapsados (10G/40G) | N-Tier 4 capas **no colapsada** (10G cobre Cat 7) | 2 capas: agregación/núcleo colapsado + FEX (10G/40G) | 3 niveles: núcleo/agregación colapsado + FEX (10G/40G) |
| **Configuración en emuladores** | Comandos reales de red, firewall, hipervisor y cloud | Esquema lógico en simulador + lista de protocolos | Teórica por capas (sin emulación práctica) | Comandos teóricos (STP/VLANs, ACLs, LVM) | Teórica por capas (sin emulación práctica) |
| **Climatización** | CRAC + pasillo frío cerrado + suelo técnico | Evaporativo indirecto (2N) + falso suelo | *Close Control* expansión directa + falso suelo | CRAC (2N) + *chillers* + pasillos cerrados + suelo técnico | Expansión directa (N+1) + *free cooling* + pasillo frío cerrado |
| **Eléctrico** | SAIs (N+1) + 1 grupo electrógeno + PLC | 2 SAIs (2N) + 1 grupo electrógeno + 2 PDUs/rack | 2 SAIs doble conversión + 1 generador + blindosbarra | 8 SAIs + 1 generador + PLC + PDUs monitorizables | 4 SAIs (N+1) + 2 generadores + blindobarras |
| **Monitorización / DCIM** | Distribuida (hipervisor, PLC, SNMP en SAIs) | SNMP en equipos + sala de operadores (sin DCIM) | Distribuida (sensores IP, SNMP, alertas SMS/email) | Distribuida (PDUs web, SNMP SAIs, PLC, CCTV) | Muy limitada / sin capítulo específico |
| **Diagrama de bloques global** | No (solo parciales) | No (solo parciales) | Parcial (lógico global + físico de racks) | No (solo parciales) | No (solo parciales) |
| **Presupuesto** | Parcial (~600 k€, sin obra civil ni licencias) | Parcial por subsistemas (sin obra civil ni mano de obra) | Parcial por subsistemas (sin obra civil ni licencias) | Parcial (~2,01 M€, sin obra civil, cableado ni licencias) | Muy parcial (solo hardware IT y generadores) |
| **Tarea 3: Reflexión** | Sí (autocrítica y mejoras) | Muy breve (solo valoración académica) | No | Muy breve (conclusiones generales) | No |

---

## 3. Puntos generales tratados por bloque del enunciado

### 3.1. Estructura formal y documentación
* **Extensión habitual**: Entre 42 y 86 páginas, organizadas en capítulos secuenciales por subsistema (en lugar de agrupar estrictamente bajo los títulos Tarea 1, Tarea 2 y Tarea 3).
* **Índices**: Todos incluyen índice general y la mayoría añade índice de figuras (entre 35 y 84 ilustraciones); solo alguno incluye índice de tablas y ecuaciones.
* **Elementos formales frecuentemente omitidos**:
  * **Resumen ejecutivo** tras el índice (solo presente en 2 de los 5 proyectos).
  * **Glosario de acrónimos** (ausente en los 5 proyectos; como mucho se usan notas al pie aisladas).
  * **Planificación temporal** (tabla de tareas, duración, fechas de inicio/fin): ausente en los 5 proyectos.
  * **Anexos**: ningún proyecto separa los anexos del cuerpo principal.
* **Bibliografía**: Oscila entre 9 y 37 referencias, con predominio de enlaces web a hojas técnicas y artículos divulgativos; pocos citan formalmente estándares completos (TIA-942, ASHRAE, ISO, UNE) en la bibliografía final.

### 3.2. Tarea 1 — Estado del Arte
* **Enfoque común**: Todos introducen primero la clasificación de disponibilidad **Tier I–IV** (estándar TIA-942 / organismo certificador) y sus porcentajes de disponibilidad/indisponibilidad anual, para luego describir entre **4 y 8 centros de datos reales** de distintos sectores (banca, telecomunicaciones, proveedores *cloud*/*colocation*, supercomputación, organismos públicos).
* **Criterios analizados habitualmente**: Nivel Tier, superficie ($m^2$), potencia eléctrica (MW), redundancia (N+1, 2N, 2N+1), sistemas de refrigeración (*free cooling*, agua fría, evaporativa, pasillos contenidos), eficiencia energética (**PUE**), seguridad física (biometría, CCTV, esclusas), protección contra incendios (gas inerte, agua nebulizada, aspiración) y conectividad.
* **Patrón de carencia**: Ninguno incluye una verdadera **tabla resumen de ventajas y desventajas** comparadas; la mayoría se queda en descripciones narrativas individuales o en matrices de datos con celdas vacías por falta de información pública.

### 3.3. Tarea 2 — Diseño del CPD

#### Instalación física
* **Zonificación estándar**: Planta rectangular dividida en **3 o 4 áreas contiguas** (sala IT / cómputo, una o dos salas técnicas para climatización/SAI/extinción, sala de administración/operadores y ubicación exterior o separada para el grupo electrógeno y depósito de combustible).
* **Conducción de aire**: Uso generalizado de **falso suelo técnico** para insuflar aire frío hacia los racks (con contención de **pasillo frío cerrado** en los diseños más cuidados) y retorno superior o hacia sala técnica.
* **Detalles constructivos destacables**: En algún proyecto se especifican materiales ignífugos (tabiquería RF, pintura intumescente, puertas cortafuegos normalizadas), mantenimiento de sobrepresión en sala IT, justificación de desviaciones respecto a TIA-942 por espacio, y sala previa de desembalaje para no introducir embalajes en la sala IT.

#### Sistema de procesamiento
* **Dos estrategias dominantes**:
  1. **100 % alta densidad (*blade*)**: Chasis modulares de 10U con 16–18 servidores *blade* por chasis, orientados a consolidación mediante virtualización (hipervisor tipo 1 y/o plataforma *cloud* IaaS).
  2. **Arquitectura híbrida (*blade* + rack 1U/2U)**: Combinación habitual para alcanzar el requisito de 300 servidores (p. ej., 160 *blade* en 10 chasis + 140 servidores en rack).
* **Criterios de dimensionamiento**: Se justifican por ahorro de espacio (U), densidad energética y escalabilidad, pero **casi nunca se incluye un cálculo cuantitativo real de cargas** (vCPU, RAM, IOPS por servicio). Solo un proyecto plantea una separación lógica *n-Tier* (*Front-end*, *Aplicación*, *Back-end*).

#### Sistema de almacenamiento
* **Arquitectura predominante**: **SAN** en red compartida (mediante Fibre Channel, iSCSI a 10 Gbps o FCoE convergente), frente a un único proyecto que opta por **NAS** escalable a 10G/40G.
* **Redundancia y RAID**: Uso extendido de **RAID 5 + RAID 1** (en pares de cabinas apilables) o **RAID 6** (doble paridad), además de esquemas de replicación distribuida en clúster o doble cabina espejo.
* **Gestión**: En entornos virtualizados se emplea **LVM** sobre almacenamiento compartido para abstraer volúmenes lógicos. Rara vez se detallan políticas completas de copias de seguridad (*backup* externo, RPO/RTO).

#### Sistema de comunicaciones
* **Topologías**:
  * **Núcleo y agregación colapsados** (en 4 de los 5 proyectos) para equilibrar coste, latencia y puertos, combinando extensores de matriz (*Fabric Extenders*) en acceso con switches de núcleo/agregación a **10 Gbps y 40 Gbps** sobre **fibra óptica** (SFP+ / QSFP+).
  * **Arquitectura N-Tier no colapsada de 4 capas** (1 proyecto) con fines analíticos, usando cableado de cobre apantallado **Categoría 7 (10GBase-T)**.
* **Redundancia**: Enlaces *Dual-Homed*, agregación de enlaces (**LACP / Port-Channel**), redundancia de puerta de enlace (**VRRP / HSRP**) y doble router de frontera hacia ISP.

#### Configuración en emuladores
* **Brecha práctica**: La mayoría de los proyectos **no aportan evidencia de simulación en emulador** (se quedan en listados teóricos de protocolos: VLAN/PVLAN, RSTP/PVRST, OSPF, BGP, VRRP/HSRP, QoS, ACLs, uRPF, *Stateful Firewall*, IDS).
* Solo un proyecto documenta comandos reales de configuración de red, cortafuegos, clonación de hipervisores y despliegue *cloud*, y otro aporta un esquema de topología en simulador junto al detalle de parámetros.

#### Armarios, canalizaciones y cableado estructurado
* **Armarios**: Entre 6 y 20 racks estándar de 19" (**42U** o **47U**), con puertas perforadas y doble PDU. Se reserva espacio libre para crecimiento y, en los mejores diseños, se colocan **paneles ciegos** en las unidades vacías y los chasis *blade* / cabinas en la parte inferior por peso y refrigeración.
* **Canalizaciones y etiquetado**: Tendido por falso suelo (separando datos y potencia) o acometida superior; el etiquetado varía desde nomenclatura básica por función hasta codificación normalizada (**EIA/TIA-606-A**) vinculada a inventario. Varios proyectos omiten el detalle físico de bandejas y canalizaciones.

#### Subsistema de climatización
* **Estrategias**: Unidades CRAC/de precisión de expansión directa, refrigeración evaporativa indirecta o combinación con ***free cooling*** exterior (justificado con datos climáticos locales).
* **Consignas y cálculos**: Referencia habitual a rangos **ASHRAE** (18–27 °C y humedad controlada), cálculo de carga térmica sensible a partir de la potencia TI + iluminación + personas + pérdidas eléctricas (~5 %), y redundancia **N+1** o **2N** en unidades interiores.
* **Carencias frecuentes**: Confusión o falta de detalle en el cálculo frigorífico en algunos proyectos, y escasa integración de la monitorización **SNMP** específica de las unidades de clima.

#### Subsistema eléctrico
* **Cálculo de potencia**: Inventario por componente IT (sumando entre ~70 kW y ~190 kW según el diseño).
* **Respaldo y autonomía**:
  * **SAIs** (desde unidades modulares hasta equipos trifásicos de doble conversión de 160 kVA) con tarjeta **SNMP** y objetivo de 10–15 minutos de autonomía hasta el arranque del generador. *Error recurrente detectado en 2 proyectos*: confundir potencia (W/kW) con energía (Wh/kWh) al dimensionar la autonomía.
  * **Grupo electrógeno diésel** (de 100 a 350 kVA, único o duplicado) con depósito exterior calculado para autonomías desde horas hasta 72 h o 1 semana.
* **Distribución y control**: Doble PDU por rack (inteligentes/monitorizables en los mejores casos), uso de **blindobarras (*busway*)** en dos proyectos, y automatización del arranque/sensores mediante **PLC** con servidor web en otros dos.

#### Subsistema de monitorización y gestión
* **Punto débil generalizado**: Ninguno de los 5 proyectos diseña una plataforma **DCIM** integral y unificada. Todos recurren a monitorización distribuida por subsistema (SNMP en SAIs y switches, servidor web del PLC, consola del hipervisor, central de incendios, software de cámaras/biometría).

#### Diagrama de bloques completo
* Ningún proyecto incluye un **diagrama de bloques global único** que integre simultáneamente infraestructura física, eléctrica, clima, seguridad, red, cómputo, almacenamiento y software; todos presentan diagramas parciales por capas o subsistemas.

#### Presupuesto
* **Partidas habituales**: Hardware IT (servidores, chasis, cabinas, discos), electrónica de red y seguridad, racks/PDUs, SAIs, grupos electrógenos, climatización y (cuando se diseñan) extinción de incendios y seguridad física.
* **Partidas sistemáticamente omitidas**: **Obra civil** (falso suelo, cerramientos, tabiquería ignífuga, pintura), **cableado y canalizaciones** completas, **licencias de software** (hipervisores, SO, DCIM), **mano de obra / instalación** y **OPEX / mantenimiento anual**.

### 3.4. Tarea 3 — Reflexión
* Solo un proyecto realiza una reflexión técnica y autocrítica realista (evaluando su propio nivel Tier alcanzado, limitaciones de presupuesto minorista y necesidad de equipo multidisciplinar).
* Dos proyectos se limitan a conclusiones breves sobre el aprendizaje académico o retos genéricos, y otros dos **omiten por completo** la sección de reflexión/conclusiones.

---

## 4. Temas adicionales y diferenciadores (Originalidad)

Para cubrir el **10 % de originalidad** de la rúbrica, los proyectos anteriores aportan principalmente:

1. **Protección contra incendios especializada**: Detección precoz por aspiración de aire (láser/infrarrojos con múltiples niveles de alarma), extinción automática mediante **agente gaseoso limpio inerte** (cálculo volumétrico de sala, cilindros, colector, boquillas) y protección pasiva (tabiques RF, puertas cortafuegos, pintura intumescente).
2. **Seguridad física integral**: Control de accesos multifactor (biometría + RFID + clave) por zonas con desbloqueo ante incendios, videovigilancia IP (CCTV) y sensores de detección de fugas de fluidos.
3. **Automatización industrial y distribución eléctrica avanzada**: Control de grupo electrógeno y sensores mediante **PLC** con alertas SNMP/SMS, y distribución en sala mediante **blindobarras (*busway*)**.
4. **Sostenibilidad y eficiencia energética**: Uso de refrigeración evaporativa o *free cooling* apoyado en datos meteorológicos locales, cerramiento de pasillos y referencia al **PUE**.
5. **Recursos visuales y estándares complementarios**: Vistas frontales U a U de cada rack, modelado 3D de la sala, etiquetado normalizado **EIA/TIA-606-A** y seguridad lógica en profundidad (uRPF, *antispoofing*, IDS, ACLs multinivel).

---

## 5. Errores frecuentes a evitar y recomendaciones para el nuevo proyecto

Para superar claramente el nivel de los proyectos anteriores y cumplir al 100 % con `ENUNCIADO.pdf`:

1. **Cumplir la estructura formal completa**: Incluir **resumen ejecutivo** justo después del índice, **glosario de acrónimos** completo, **tabla de planificación temporal** (con tareas, duración y fechas) y **anexos** (por ejemplo, volcados completos de configuración de emuladores).
2. **Homogeneizar el Estado del Arte**: Evaluar todos los centros reales bajo los **mismos criterios** y cerrar el capítulo con una **tabla comparativa de ventajas y desventajas**.
3. **Cuidar el rigor de los cálculos**:
   * Dimensionar el cómputo y almacenamiento a partir de requisitos de carga reales (vCPU, RAM, IOPS, crecimiento).
   * Calcular la carga térmica total en kW térmicos/frigorías e incluir consignas concretas (**ASHRAE**) y **PUE estimado** del diseño propio.
   * No confundir **potencia (kW/kVA)** con **energía (kWh)** al calcular la autonomía de baterías de los SAIs, y verificar coherencia entre potencia de SAI y potencia del grupo electrógeno.
4. **Evidenciar la configuración en emuladores**: Incluir topología probada, direccionamiento IP, VLANs, LACP, enrutamiento, redundancia (HSRP/VRRP) y virtualización/gestión de servidores con capturas o configuraciones verificadas.
5. **Centralizar la monitorización (DCIM/SNMP)**: Definir una arquitectura de gestión e inventario unificada (alertas, umbrales, SNMP en clima, eléctrico, red y cómputo).
6. **Incluir un diagrama de bloques global**: Un esquema único que conecte todos los subsistemas físicos y lógicos.
7. **Cerrar un presupuesto coherente y completo**: Verificar que todo lo diseñado (incluida obra civil, falso suelo, cerramientos, cableado, licencias de software, mano de obra y mantenimiento) aparece en el presupuesto y que las cantidades coinciden exactamente con el texto.
8. **Redactar una Tarea 3 (Reflexión) sólida**: Comparar explícitamente el CPD diseñado frente a los casos del estado del arte (nivel Tier alcanzado, ventajas, desventajas, compromisos coste/disponibilidad y posibles mejoras).
