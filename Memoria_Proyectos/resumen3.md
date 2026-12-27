# Resumen Técnico — Proyecto 3

> **Nota sobre fuentes**: Todas las páginas del documento analizado cuentan con capa de texto extraíble; no se han detectado páginas escaneadas sin texto.

---

## 1. Estructura general y aspectos formales

El documento sigue una estructura técnica lineal dividida en un resumen inicial, índices y 13 capítulos principales:

* **Portada y Resumen**: Incluye un breve resumen ejecutivo previo al índice de contenidos, donde se contextualiza la implantación de un nuevo CPD institucional, se justifica el abandono de arquitecturas colapsadas por criterios de rendimiento y se define el alcance desde la distribución física de salas hasta las capas hardware y software.
* **Índices**: Índice general de contenidos e índice de figuras (53 figuras en total).
* **Capítulos**:
  1. Estado del arte
  2. Esquema de instalación físico
  3. Sistema de procesamiento
  4. Sistema de almacenamiento
  5. Sistema de comunicaciones
  6. Configuración de los equipos
  7. Sistema de armarios, canalizaciones y cableado
  8. Subsistema de climatización
  9. Sistema eléctrico
  10. Instalaciones de seguridad
  11. Diagrama de bloques
  12. Presupuesto
  13. Bibliografía
* **Glosario de acrónimos**: **No incluye** un glosario específico de acrónimos.
* **Planificación temporal**: **No incluye** cronograma ni tabla de tareas/fechas.
* **Bibliografía / fuentes oficiales**: Incluye ~30 referencias web al final del documento, combinando material docente, documentación de organismos de certificación y estandarización (Uptime Institute, BICSI sobre ANSI/TIA-942A e ISO/IEC 24764), boletines técnicos y hojas de especificaciones de equipamiento.
* **Anexos**: **No incluye** anexos.

---

## 2. Tarea 1 — Estado del Arte

### Enfoque del estudio práctico
El capítulo comienza contextualizando las tendencias actuales de los centros de datos (computación en la nube, convergencia, virtualización, baja latencia, seguridad, refrigeración y eficiencia energética) y presentando la clasificación **Tier (I a IV)** del Uptime Institute, acompañada de un cuadro resumen de propiedades Tier y una subsección dedicada a describir dicha entidad certificadora.

A continuación, se analizan cuatro centros de datos reales representativos de distintos niveles de certificación (sin incluir sus nombres comerciales en este resumen):
1. **Proveedor internacional de servicios TI (Tier IV)**: Disponibilidad del 99,99 %, arquitectura eléctrica **2N** con doble acometida, 10 kW por gabinete, redes de ultra baja latencia, contención de pasillos fríos, control de acceso biométrico con esclusas, conectividad multi-operador, construcción antisísmica, detección temprana de incendios por aspiración, sistema BMS y certificaciones ITIL, SSAE16 tipo II, ISO 20000 e ISO 27001.
2. **Gran entidad financiera (Tier IV con doble certificación en diseño y construcción)**: Instalación de 20.000 m² con doble nivel de redundancia, subestación eléctrica dedicada (16 MW), 8 grupos electrógenos con 96 horas de autonomía, sistema de refrigeración con depósitos de agua fría para 10 minutos de respaldo hasta el arranque de generadores, medidas de eficiencia energética (*free-cooling* exterior en meses fríos, reutilización de calor para calefacción, paneles solares térmicos), pasillos fríos/calientes y gran densidad de cableado de cobre y fibra.
3. **Proveedor global de servicios de alojamiento (Tier III)**: Redundancia **N+1** en PDUs, generadores y climatización (sin punto único de fallo), enfoque en sostenibilidad operativa y reducción de costes energéticos mediante un PUE optimizado.
4. **Empresa de servicios *cloud* y mensajería electrónica (Tier II)**: Modelo de alta disponibilidad basado en un Centro de Recuperación de Desastres (DRC) externo con réplica síncrona en tiempo real, configuración **activo-activo** en servidores y comunicaciones, y certificaciones ISO 27001 y SAS70 Tipo II.

### Criterios comparados y tabla comparativa
* Los casos se describen de forma narrativa individual (secciones 1.2 a 1.5), mencionando de manera desigual aspectos como redundancia, capacidad energética/cómputo, refrigeración, seguridad física, conectividad y certificaciones.
* **No se incluye una tabla comparativa** estructurada de ventajas y desventajas entre los centros analizados ni frente a los criterios técnicos evaluados.

---

## 3. Tarea 2 — Diseño del CPD

### Instalación física
* **Dimensiones y zonificación**: Sala rectangular de 26 m × 6 m (156 m²), dividida en tres espacios contiguos:
  * **Sala de control** (extremo oeste, 6 m × 4 m).
  * **Sala IT** (zona central, 6 m × 15 m), donde se alojan los racks de servidores y comunicaciones.
  * **Sala técnica** (extremo este), destinada al SAI, climatización y sistema antiincendios.
* **Obra civil y protección pasiva**: Paredes ignífugas configuradas para mantener presión de vacío/sobrepresión que optimice la refrigeración; tabiquería de placas de yeso laminado resistentes al fuego (RF-60/90/120, espesor total de 115 mm sobre perfilería de acero galvanizado de 70 mm); puertas cortafuegos RF blindadas con barra antipánico y ojo de buey conforme a la norma **UNE-EN 13501-2:2004**; y pintura ignífuga/intumescente resistente hasta 600 °C.
* **Conducción de aire y canalizaciones**: Se emplea falso suelo técnico tanto para el tendido de canalizaciones eléctricas/datos como para la insuflación de aire frío.

### Sistema de procesamiento
* **Enfoque híbrido**: Combina infraestructura **blade** (alta densidad, escalabilidad y ahorro de espacio/coste a largo plazo) con **servidores en rack de 2U** (para cargas que requieran dedicación física exclusiva y ampliaciones futuras).
* **Arquitectura blade**: Un chasis modular equipado con 14 nodos de cómputo (procesadores de 8 núcleos y 32 GB de RAM por nodo), 2 módulos de conmutación FEX integrados, 1 módulo KVM y 5 fuentes de alimentación de 2500 W con redundancia **N+1**.
* **Servidores en rack**: Equipos de 2U con procesadores de 6 núcleos, 32 GB de RAM, doble fuente de alimentación de 900 W (redundancia) y tarjeta de red dual de 10 GbE.
* **Criterios de dimensionamiento y virtualización**: No se realiza un cálculo cuantitativo de necesidades de CPU, RAM o IOPS por aplicación, ni se detalla la plataforma de virtualización (únicamente se lista compatibilidad de hipervisores en el apartado de almacenamiento).

### Sistema de almacenamiento
* **Arquitectura**: Red de almacenamiento **SAN** sobre Fibre Channel (FC), conectada directamente a los switches de la capa de agregación mediante fibra óptica.
* **Equipamiento y capacidad**: Cabina de almacenamiento en rack (2U) para 24 discos de 2,5" intercambiables en caliente (escalable hasta 96 discos / 192 TB), con controladores RAID FC redundantes (8/16 Gbps) y 4+4 puertos host FC-AL redundantes de 8 Gbps. Se equipa con 24 discos SAS HDD (10.000 RPM) de 1,8 TB (43,2 TB brutos) y se duplica con una **segunda cabina idéntica** para replicación ante fallo físico completo.
* **Nivel RAID y sistema de ficheros**: Se selecciona **RAID 6** (doble paridad, tolerancia al fallo simultáneo de 2 discos), obteniendo una capacidad útil de **39,6 TB** ($N-2$). Se justifica la mitigación de la penalización en escritura agrupando escrituras en bloques. Compatible con múltiples hipervisores y sistemas operativos.

### Sistema de comunicaciones
* **Topología**: Arquitectura jerárquica **N-Tier no colapsada** en 4 capas (Borde/Edge, Núcleo/Core, Agregación y Acceso). Se justifica no colapsar núcleo y agregación por motivos analíticos/formativos para estudiar las funciones de cada capa por separado, asumiendo mayor latencia y coste. Aunque no se duplican capas completas, sí existe redundancia de equipos y enlaces.
  * **Borde (Edge)**: 2 routers modulares en configuración activo/espera con interfaces Ethernet hasta 10 GbE y módulos de servicios de seguridad.
  * **Núcleo (Core)**: 2 switches modulares de capa 3 interconectados entre sí mediante enlaces agregados redundantes.
  * **Agregación**: 2 switches modulares de capa 3 interconectados entre sí (4 enlaces redundantes), con el núcleo y con acceso. Actúan como puerta de enlace de las VLANs, enrutamiento inter-VLAN, servicios de seguridad/aplicación y conexión FC/FCoE a la SAN.
  * **Acceso**: 8 switches de capa 2 (48 puertos 10GbE/GbE + 2 combo SFP) en disposición **Top-of-Rack (ToR)** con enlaces redundantes hacia agregación y servidores.
* **Medios de transmisión y conectores**: Cableado de par trenzado apantallado **Categoría 7 (S/FTP) 10GBase-T** con conectores **RJ45** blindados para la red Ethernet; **fibra óptica multimodo dúplex (3,0 mm)** con conectores ópticos multimodo para la SAN.
* **Velocidades**: Enlaces a 10 Gbps; se incluye un balance básico de puertos y ancho de banda por capa (80 Gbps agregados en núcleo frente a 240 Gbps máximos; 240 Gbps en agregación al límite del equipo; 40 Gbps de subida y 60 Gbps hacia servidores en acceso de 100 Gbps máximos).

### Configuración en emuladores
* **No se muestran configuraciones prácticas en emuladores de red**; en su lugar, se especifica de forma conceptual el conjunto de protocolos y políticas por zona de red:
  * **Internet Edge**: OSPF con autenticación, SNMP, SSH, AAA, filtrado *antispoofing*, uRPF, ACLs, limitación de tasa de tráfico (*rate limiting*), NIDS y desactivación de servicios innecesarios.
  * **Núcleo**: VLAN, agregación de enlaces (EtherChannel/LACP), OSPF autenticado, SNMP, SSH, AAA y desactivación de servicios innecesarios.
  * **Agregación**: VLAN, EtherChannel/LACP, Rapid PVST (con selección de switch raíz por prioridad), HSRP (IP virtual por grupos de VLAN con balanceo activo/respaldo, temporizadores y *preemption delay*), OSPF para IPv4/IPv6 (ajuste de temporizadores de convergencia y SVI pasivas), balanceo de carga (capas 4 y 7), *Zoning* y VSAN en SAN, ACLs específicas, *Stateful Firewall*, NIDS y uRPF.
  * **Acceso**: Segmentación lógica en tres niveles (Front-End, Aplicación, Back-End), VLANs por granja de servidores, extensores de tejido (FEX) en topología *dual-homed* con Port-Channel, Rapid PVST (puertos de acceso y troncales), seguridad de puertos, inspección ARP, NIDS y HIDS.

### Armarios, canalizaciones y cableado estructurado
* **Racks**: 10 armarios de **47U** (2250 mm de altura, hasta 1200 mm de profundidad, carga máxima 1000 kg) con puertas delantera y trasera microperforadas (nido de abeja) con cerradura, entrada de cables superior/inferior con cepillo y toma de tierra.
* **Regletas (PDUs)**: 4 regletas verticales por rack (15 tomas cada una, 16 A, 4000 W, con magnetotérmico integrado), garantizando más de una toma por unidad U.
* **Canalizaciones y gestión**: Tendido bajo **falso suelo técnico** manteniendo separación física entre cableado de potencia y cableado de datos. Uso de FEX en topología *dual-homed* para reducir el cableado horizontal.
* **Etiquetado e inventario**: Se aplica la normativa **EIA/TIA-606-A** (nomenclatura estructurada de planta, armario, panel de parcheo y toma) respaldada por una aplicación con base de datos para el inventario físico.

### Subsistema de climatización
* **Estrategia de refrigeración**: Equipos de precisión tipo **"Close Control"** de expansión directa (bomba de calor con compresores *inverter* y *scroll*), controlados por microprocesador, capaces de enfriar, calentar, humidificar y deshumidificar. Dimensionados teóricamente para operación 24×365 y al 120 % de la carga térmica total.
* **Distribución del aire**: Insuflación por **falso suelo técnico** manteniendo la sala en sobrepresión (para evitar entrada de polvo) y retorno superior. No se implementa cerramiento físico de pasillos fríos/calientes, aunque se consideran zonas de pasillo caliente para ubicar sensores.
* **Consignas ambientales**: Se indica 21 °C ± 1 °C y 60 % HR ± 2 % en el capítulo de instalación física, y 22 °C ± 3 °C y 50 % ± 10 % HR en el capítulo de climatización.
* **Filtrado y monitorización**: Filtros estándar (EU4-EU5) y de alta eficacia (EU6-EU9, 99 %) conforme a **ASHRAE Standard 52.1**. Monitorización remota mediante termómetro IP compatible con **SNMP** y alertas por correo electrónico. No se especifica redundancia N+1 en el compresor exterior.

### Subsistema eléctrico
* **SAI**: Arquitectura de doble conversión (**Online**) con 2 unidades trifásicas de **160 kVA / 144 kW** (ampliables a 200 kVA), tecnología IGBT/DSP, factor de potencia de salida 0,9 (entrada > 0,99), eficiencia hasta 96 %, redundancia N+X, *bypass* estático y manual para mantenimiento sin corte, y ampliación de baterías/paralelo y sustitución de ventiladores **en caliente**.
* **Baterías**: Selladas de plomo-ácido sin mantenimiento (vida media estimada de 2 años), con control periódico de impedancia/conductancia. No se calcula la autonomía exacta en minutos ni la potencia total de la carga IT.
* **Grupo electrógeno**: 1 generador **diésel** de **150 kVA / 120 kW** continuos (172 kVA / 137 kW máximos), normativa de emisiones EUIIIa, conmutación 50/60 Hz, consumo de 21 l/h al 75 % de carga (ISO 8528-3) y cuadro de control digital con arranque automático. No se especifica capacidad del depósito de combustible ni horas de autonomía.
* **Distribución y monitorización**: Distribución desde el cuadro eléctrico principal hacia los racks mediante sistema de **blindosbarra** (hasta 1000 A por línea). Tarjeta de gestión **SNMPv1/v3** (IPv4/IPv6) integrada en el SAI con servidor web, MIB estándar (RFC1628), pruebas de descarga, apagado ordenado de servidores y envío de alertas.

### Subsistema de monitorización y gestión
* No se adopta una plataforma DCIM integral única, sino una combinación de gestión de inventario y monitorización ambiental/seguridad:
  * **Inventario**: Base de datos vinculada al etiquetado EIA/TIA-606-A.
  * **Sensores y alertas**: Sensores ambientales IP con soporte **SNMP traps** para temperatura, humedad, iluminación, detección de fugas de fluidos/agua (en climatización y antiincendios), nivel de baterías del SAI y detección precoz de incendios por aspiración (con 5 niveles de alarma).
  * **Notificaciones**: Servidor central que recoge los datos de sensores y cámaras IP para enviar alertas personalizadas por **SMS y correo electrónico** según el rol del personal y el tipo de incidente, con acceso web restringido.

### Diagrama de bloques completo
* **Diagrama lógico global**: Representa la arquitectura completa de red N-Tier no colapsada desde el borde de Internet hasta los servidores y el almacenamiento SAN.
* **Diagramas físicos de racks**: Vistas frontales U a U de los armarios (replicados hasta completar los 10 racks): los racks 1 y 3 alojan servidores rack, switches de acceso en la parte superior y la cabina SAN en la base (para aprovechar mejor el aire frío del suelo); los racks 2 y 4 alojan los chasis blade; y el rack 5 aloja los equipos de agregación, núcleo y borde.
* **Diagrama software**: Esquema en capas de los servicios de seguridad y red ejecutados en agregación (balanceador de carga, firewall, sistema de detección de intrusos y cifrado).

### Presupuesto
* Se presenta desglosado por partidas correspondientes a los 7 subsistemas técnicos: procesamiento, almacenamiento, comunicaciones, armarios/cableado, climatización, eléctrico y monitorización/seguridad física.
* **Partidas omitidas**: No se incluyen costes de **obra civil** (tabiquería ignífuga, puertas cortafuegos, falso suelo, pintura), **sistema de extinción por gas**, **blindosbarra**, **licencias de software** (sistemas operativos, hipervisores, inventario, monitorización), **mano de obra / instalación** ni **mantenimiento**.

---

## 4. Tarea 3 — Reflexión

* **Ausencia de apartado de reflexión**: El documento **no incluye** un capítulo de reflexión, conclusiones finales ni análisis comparativo de ventajas y desventajas del diseño propuesto frente a los casos del estado del arte. La memoria finaliza directamente tras el presupuesto y la bibliografía.

---

## 5. Originalidad y temas adicionales

* **Seguridad física integral**: Diseño detallado de control de accesos mediante cerraduras combinadas (huella dactilar + clave + llave) con registro de auditoría, roles de usuario, tarjetas temporales para visitantes y desbloqueo automático en caso de incendio; puertas de rack con doble chapa perforada y cerradura; circuito de videovigilancia IP PoE con 6 cámaras y grabación remota; y buenas prácticas operativas.
* **Protección contra incendios activa y pasiva**: Combinación de tabiquería RF, pintura intumescente (hasta 600 °C), puertas cortafuegos normalizadas, detección precoz por aspiración de aire con análisis láser/infrarrojo (5 niveles de alarma) y extinción por agentes gaseosos limpios/inertes conformes al Protocolo de Kioto.
* **Detección de fugas de fluidos**: Sensores específicos en zonas próximas a conducciones de climatización y extinción.
* **Distribución eléctrica por blindosbarra**: Alternativa modular al cableado convencional para facilitar ampliaciones y mantenimiento.
* **Seguridad lógica en profundidad**: Incorporación de técnicas como uRPF, *antispoofing*, limitación de tasa, inspección ARP, NIDS/HIDS, *Stateful Firewalls* y control de acceso hardware basado en etiquetas de seguridad.

---

## 6. Valoración útil para preparar un nuevo trabajo

### Puntos fuertes e ideas reutilizables
* **Zonificación y detalle constructivo**: La división clara en tres salas (control, IT y técnica) con especificaciones concretas de resistencia al fuego (RF), falso suelo y sobrepresión es muy sólida y fácil de adaptar.
* **Diagramas de elevación de racks (U a U)**: Excelente recurso visual para justificar la ubicación física de los equipos según criterios térmicos (almacenamiento abajo) y de optimización de cableado (switches ToR en el mismo rack).
* **Cobertura de seguridad física y ambiental**: El enfoque conjunto de biometría vinculada a emergencia de incendios, CCTV, sensores de fugas y detección precoz por aspiración aporta mucho valor añadido.
* **Estandarización del etiquetado**: La aplicación práctica de la norma EIA/TIA-606-A con ejemplo de codificación e inventario.

### Carencias o apartados flojos respecto al enunciado
* **Falta de bloques clave**: Ausencia total de la **Tarea 3 (Reflexión)**, de **tabla comparativa** en el Estado del Arte, de **glosario de acrónimos**, de **planificación temporal** y de **anexos**.
* **Ausencia de cálculos de dimensionamiento**: No se calculan cargas térmicas (frigorías/kW térmicos), potencia eléctrica total de los equipos IT, autonomía de baterías del SAI ni capacidad del depósito de combustible del generador, ni se justifica cuantitativamente la capacidad de cómputo.
* **Inconsistencias técnicas**:
  * Consignas de temperatura/humedad distintas entre capítulos (21 °C / 60 % HR frente a 22 °C / 50 % HR).
  * Grupo electrógeno (150 kVA) de menor potencia nominal que un único SAI (160 kVA), además de instalar dos SAIs de 160 kVA sin justificar el reparto de cargas.
  * Discrepancia entre los nodos blade descritos en texto (14) y los contabilizados en el presupuesto (16), así como inclusión de unidades portátiles de climatización junto a un compresor exterior industrial.
* **Presupuesto incompleto**: Faltan partidas esenciales de obra civil, extinción por gas, licencias software, mano de obra y mantenimiento.
* **Sin evidencias de emulación**: El apartado de configuración de equipos es puramente teórico y no aporta topologías probadas ni configuraciones en emulador.
