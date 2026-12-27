# Resumen Técnico — Proyecto 1

---

## 1. Estructura general y aspectos formales

* **Extensión y organización:** El documento consta de 86 páginas organizadas en portada, índice general, índice de ilustraciones (84 figuras) y 19 capítulos numerados secuencialmente.
* **Secciones principales:**
  1. Introducción (clasificación según estándar TIA-942).
  2. Estado del arte de centros de datos reales (casos por nivel Tier).
  3. Diseño del CPD (distribución física en planta).
  4. Sistema de procesamiento.
  5. Sistema de almacenamiento.
  6. Sistema de comunicación.
  7. Sistema de climatización.
  8. Grupo electrógeno.
  9. SAIs.
  10. Control del grupo electrógeno y otros elementos (automatización).
  11. Sistema antiincendios.
  12. Consumo eléctrico (cómputo y climatización).
  13. Cableado estructurado.
  14. Instalación física de chasis y servidores de alta densidad.
  15. Configuración de equipos (virtualización, clonación y plataforma cloud).
  16. Configuración de los equipos de red (VLANs, agregación de enlaces y cortafuegos).
  17. Presupuesto.
  18. Conclusiones.
  19. Referencias.
* **Resumen ejecutivo:** **No incluye** resumen ejecutivo tras el índice; pasa directamente del índice de ilustraciones al capítulo 1.
* **Glosario de acrónimos:** **No incluye** glosario de términos ni acrónimos.
* **Planificación temporal:** **No incluye** cronograma, tabla de tareas/fechas ni diagrama de Gantt.
* **Bibliografía y fuentes oficiales:** Incluye 35 referencias en el capítulo final, compuestas mayoritariamente por enlaces web a hojas de especificaciones técnicas, blogs especializados, wikis de proyectos de código abierto y portales tecnológicos. Cita la normativa **ASHRAE** (Comité Técnico 9.9) y al organismo certificador de niveles **Tier**, aunque el formato bibliográfico es desigual y recurre con frecuencia a fuentes secundarias.
* **Anexos:** **No incluye** sección de anexos; todos los esquemas, capturas de pantalla, comandos de configuración y tablas presupuestarias se integran dentro de los capítulos principales.

---

## 2. Tarea 1 — Estado del Arte

* **Enfoque del estudio práctico:** Parten de la introducción teórica de los niveles de disponibilidad según **TIA-942** (Tier I a Tier IV, con sus porcentajes de disponibilidad y horas anuales de indisponibilidad), añadiendo de forma particular un denominado "Tier 0" orientado a supercomputación y almacenamiento de ultra alto rendimiento. A continuación, analizan cinco centros de datos reales representativos de cada categoría:
  * **Tier 0 (Supercomputación):** Centro europeo de cálculo intensivo basado en nodos agrupados en islas, red de interconexión de ultra baja latencia y alto ancho de banda, y refrigeración por agua templada.
  * **Tier I y II (Colocation a medida):** Operador europeo con múltiples centros en distintos países que ofrece soporte multi-tier adaptado a cliente (descripción muy breve, de apenas un párrafo).
  * **Tier III (Centro comercial certificado en disponibilidad y sostenibilidad):** Detalla su modelo de explotación (salas privadas dedicadas de hasta 100 bastidores y jaulas de seguridad compartidas), capacidad energética global, autonomía de combustible, SAIs redundantes, refrigeración por agua con detección de fugas, extinción automática de incendios y videovigilancia (CCTV).
  * **Tier IV (Hiperescalador global de servicios web):** Analiza la distribución geográfica de sus centros propios y alquilados, superficie en pies cuadrados, potencia contratada en MW, diversidad de arquitecturas de servidores, pila de software de código abierto y sistema de refrigeración por aire exterior (*free cooling*) con mezcla y humidificación.
  * **Tier IV Gold (Operadora nacional de telecomunicaciones):** Analiza sus dimensiones, número de salas, doble acometida eléctrica activa simultáneamente, autonomía mediante grupos electrógenos, doble sistema de fibra óptica, refrigeración evaporativa mediante cortina de agua y control de seguridad física de nivel militar.
* **Criterios comparados:** **No siguen una matriz homogénea** de criterios a lo largo de los cinco casos. Mientras que en unos se enfatiza la arquitectura de cómputo, software y refrigeración, en otros se detallan la potencia eléctrica, la seguridad física o el coste de construcción, y en el caso Tier I/II apenas se aporta información técnica.
* **Formato de la tabla comparativa de ventajas/desventajas:** **No existe** ninguna tabla comparativa de ventajas y desventajas en el estado del arte (la única tabla de esta parte corresponde a los porcentajes de disponibilidad de TIA-942).

---

## 3. Tarea 2 — Diseño del CPD

### Instalación física
* La planta del CPD se divide en **cuatro zonas contiguas**:
  1. **Sala de climatización (izquierda):** Con acceso independiente, alberga los equipos enfriadores que inyectan aire frío hacia la sala IT y reciben el aire caliente de retorno.
  2. **Sala IT (centro-izquierda):** Contiene 20 armarios distribuidos en 4 filas de 5 armarios cada una, enfrentados por su parte frontal para conformar **dos pasillos fríos sellados/contenidos**. El aire frío se inyecta a través de falso suelo técnico y el aire caliente expulsado por la parte trasera retorna hacia la sala de climatización.
  3. **Sala de administración y reuniones (centro-derecha):** Equipada para tareas de operación, gestión y reuniones del personal técnico.
  4. **Sala eléctrica (derecha):** Alberga los SAIs, el cuadro eléctrico general y el grupo electrógeno diésel, con un depósito de combustible situado en el exterior del edificio por motivos de seguridad.

### Sistema de procesamiento
* **Enfoque de cómputo:** Servidores de tipo **blade de alta densidad** alojados en 6 chasis modulares de 10U (16 servidores de media altura por chasis, sumando **96 servidores** en total). Cada servidor dispone de procesador multinúcleo, 16 GB de RAM, adaptador de red convergente de 10 Gbps con dos puertos y dos discos SSD SATA en **RAID 1** para el sistema operativo.
* **Criterios de dimensionamiento y selección:** Se justifica la elección por densidad de ocupación (ahorro de espacio en unidades de rack respecto a servidores convencionales en formato rack) y por coste frente a otras alternativas de mercado. Calculan la potencia de cómputo agregada multiplicando el número de núcleos y frecuencia por servidor, obteniendo un total teórico de **1,38 THz**.
* **Virtualización:** Todo el cómputo se orienta a la virtualización mediante un **hipervisor tipo 1** para dar servicio interno a la institución, complementado con una **plataforma cloud IaaS de código abierto** desplegada sobre el hipervisor para ofrecer servicios de infraestructura y almacenamiento en la nube a terceros.

### Sistema de almacenamiento
* **Arquitectura:** Almacenamiento compartido en red (**SAN**) compuesto por **4 cabinas de discos SAS apilables** de 4U (con capacidad de hasta 60 bahías cada una), conectadas mediante transceptores de fibra óptica (SFP) directamente a los switches de la capa de núcleo colapsado.
* **Niveles de redundancia / RAID:** Se adquieren 200 discos SAS de 4 TB agrupados en dos pares de cabinas apiladas (100 discos por par). Dentro de cada par se configura un **RAID 5** (5 unidades lógicas con paridad distribuida, asumiendo un 20 % de pérdida de capacidad), y entre ambos pares se configura un **RAID 1** en espejo para garantizar alta disponibilidad y acceso concurrente. Esto arroja una capacidad final de **320 TB netos útiles**.
* **Sistema de ficheros y gestión:** A nivel del hipervisor, el almacenamiento compartido vía Fibre Channel / iSCSI se abstrae en repositorios de almacenamiento gestionados mediante **LVM** (gestor de volúmenes lógicos) para optimizar rendimiento y espacio, aislando su tráfico mediante una VLAN dedicada. También se contempla el almacenamiento de objetos mediante el módulo correspondiente de la plataforma cloud.

### Sistema de comunicaciones
* **Topología y arquitectura de red:** Arquitectura de **núcleo colapsado** (omitiendo la capa de distribución por restricciones presupuestarias).
  * **Capa de acceso:** 12 switches integrados directamente en los chasis blade (2 por chasis, con conexión interna sin cables hacia los servidores y virtualización del tráfico interno) más 2 switches de 48 puertos FastEthernet y 4 puertos SFP de 1 Gbps dedicados a la red de administración.
  * **Capa de núcleo colapsado:** Un chasis modular que aloja 2 switches de núcleo (con módulos de 16 puertos SFP+ de 10 Gbps cada uno) y 2 módulos balanceadores de carga integrados.
  * **Capa de frontera:** 2 routers de borde redundantes con módulos de expansión SFP+ de 10 Gbps conectados a dos proveedores de servicios de Internet (ISP).
* **Redundancia, medios y velocidades:** Todos los enlaces de datos entre capas se diseñan de forma redundante mediante agregación de enlaces con el protocolo estándar **LACP** (3 enlaces agregados entre switches de núcleo, 2 enlaces por cada conexión switch-router y 3 enlaces entre routers frontera). El medio de transmisión principal es **fibra óptica multimodo** a **10 Gbps** mediante transceptores SFP+ para minimizar latencia y maximizar ancho de banda (con enlaces de 1 Gbps en la red de administración).

### Configuración de equipos (despliegue y emulación/comandos)
* No se emplea un simulador de red genérico, sino que se documenta la configuración detallada de sistemas y electrónica de red:
  * **Hipervisor y clonación:** Instalación base del hipervisor en un primer servidor (direccionamiento IP estático, DNS, almacenamiento local) y clonación masiva al resto de los 96 servidores mediante una herramienta de clonación en modo *Live CD*. Creación de *resource pools*, repositorios de almacenamiento compartido, monitorización básica de recursos y migración en vivo de máquinas virtuales entre hosts.
  * **Plataforma cloud IaaS:** Despliegue de sus módulos principales (cómputo, almacenamiento de objetos, red, identidad, servicio de imágenes y panel web) e integración sobre los hosts del hipervisor mediante enlaces troncales VLAN y puentes de red (*bridges*).
  * **Electrónica de red y seguridad:** Configuración de VLANs dedicadas por armario de servidores (VLANs 10 a 60), VLAN de almacenamiento SAN (70), VLAN de administración (90) y VLAN nativa/gestión (99) con encapsulación estándar **IEEE 802.1Q**. Configuración de puertos troncales, agregación de enlaces **LACP** entre switches y routers, enrutamiento inter-VLAN (*router-on-a-stick* mediante subinterfaces) y configuración de cortafuegos con estado (*stateful firewall*) y listas de control de acceso (**ACL**) en los routers frontera para filtrado *antispoofing*, mitigación básica de DoS y apertura selectiva de puertos de servicio estándar.

### Armarios, canalizaciones y cableado estructurado
* **Dimensionamiento de racks:** Se prevén 20 armarios estándar de 19" (800×1000 mm), aunque el equipamiento inicial ocupa 5 armarios: 3 armarios de servidores (2 chasis blade de 10U por armario = 20U ocupadas), 1 armario de comunicaciones (2 routers de 5U, 1 chasis de núcleo de 12U y 2 switches de administración de 1U = 24U ocupadas) y 1 armario SAN (4 cabinas de 4U = 16U ocupadas).
* **Distribución y gestión del cableado:** Diferencian entre **cableado vertical** (conexiones entre los armarios de servidores, el armario de comunicaciones y el armario SAN, además del cableado interno del armario de comunicaciones) y **cableado horizontal** (conexiones desde los switches de administración hacia los puestos de control del CPD). Se incluyen diagramas de ocupación de racks y esquemas de interconexión con código de colores y recuento de latiguillos, así como un etiquetado lógico básico por función de armario (*server*, *switch*, *SAN*). No se especifica canalización física (bandejas aéreas o bajo suelo) ni normativa de etiquetado (como TIA-606).

### Subsistema de climatización
* **Estrategia de refrigeración:** Refrigeración orientada a pasillos con **contención de pasillo frío** e impulsión de aire por falso suelo técnico, evitando la mezcla de flujos fríos y calientes (*bypass* y recirculación) y recogiendo el aire caliente por la parte trasera hacia la sala de climatización.
* **Consignas normativas:** Se basan en las guías térmicas **ASHRAE** (clases 1 y 2), estableciendo rangos recomendados de **18 °C a 27 °C** de temperatura y humedad relativa por debajo del **60 %** (punto de condensación entre 5,5 °C y 15 °C).
* **Dimensionamiento y redundancia:** Calculan la carga térmica considerando únicamente el **calor sensible** (equipos TI, SAIs, iluminación a 20 W/m², distribución eléctrica al 5 % de la carga TI y personas a 100 W/persona). Estiman una necesidad de **80 kW** de potencia frigorífica y seleccionan **2 unidades CRAC** de 25–50 kW cada una (hasta 100 kW totales). No se detalla monitorización SNMP específica para las unidades CRAC ni se garantiza redundancia N+1 completa si una unidad falla a carga máxima.

### Subsistema eléctrico
* **Cálculo de potencia y cargas:** Elaboran un inventario de potencias máximas por componente TI (chasis blade, chasis de núcleo, switches, routers, cabinas, discos y consola KVM), obteniendo una demanda total de **92,5 kW**.
* **SAI y autonomía:** Dimensionan los SAIs para garantizar al menos **10 minutos de autonomía** durante el arranque del grupo electrógeno. Partiendo de unidades de 3000 VA / 2700 W, calculan la necesidad de 6 unidades y añaden 1 unidad extra para lograr **redundancia N+1** (**7 SAIs** en total). Cada SAI incorpora una tarjeta de comunicación **SNMP** (con alertas por correo y SMS) dotada de doble puerto RJ45 conectado a switches distintos.
* **Grupo electrógeno y automatización:** Instalan un grupo electrógeno diésel de **100 kVA** en sala dedicada (con doble salida de escape vertical y nivel sonoro <70 dBA) alimentado por un depósito exterior de **12.000 litros**. El control del arranque y la supervisión de sensores/actuadores se delega en un **autómata programable (PLC)** con interfaz Ethernet, servidor web integrado y capacidad opcional de comunicación SNMP y SMS. No existe doble acometida eléctrica ni doble vía de distribución hasta los racks.

### Subsistema de monitorización y gestión
* **Enfoque:** No se implementa una herramienta DCIM centralizada ni un sistema unificado de monitorización de red basado en SNMP. La gestión queda distribuida en herramientas específicas por subsistema:
  * Gestión física del chasis blade mediante su módulo de administración integrado (interfaz web/CLI y funciones KVM).
  * Supervisión de rendimiento de cómputo (CPU, RAM, disco) desde la consola de gestión del hipervisor y el panel de la plataforma cloud.
  * Alertas de estado eléctrico mediante las tarjetas SNMP/SMS/email de los SAIs.
  * Supervisión del grupo electrógeno y sensores ambientales/eléctricos mediante el servidor web del PLC (con posibilidad de pasarela SNMP).

### Diagrama de bloques completo
* El documento incluye diagramas parciales por subsistema (distribución en planta, diagrama lógico de red, esquema de cableado horizontal y ocupación de racks, esquema de comunicación del PLC y arquitectura de integración hipervisor-cloud), pero **carece de un diagrama de bloques global único** que integre conjuntamente infraestructura física, energía, climatización, red, almacenamiento y software.

### Presupuesto
* Presenta una tabla detallada en el capítulo 17 con un importe total cercano a los **600.000 €**, agrupando principalmente las siguientes partidas:
  * **Equipamiento IT y de comunicaciones:** Chasis y servidores blade, unidades SSD, cabinas y discos SAS, chasis y módulos de switches de núcleo, switches de acceso y administración, balanceadores de carga, routers frontera, transceptores SFP/SFP+ y consolas KVM.
  * **Infraestructura eléctrica y climatización:** Grupo electrógeno, SAIs con tarjetas SNMP y unidades CRAC.
  * **Infraestructura pasiva:** Armarios rack, bandejas, cerramiento de pasillo frío y latiguillos de fibra óptica.
  * **Servicios:** Una partida global de "Instalación y configuración".
* **Partidas omitidas en el presupuesto:** No se desglosan costes de **obra civil** (falso suelo, tabiquería, adecuación de salas), **sistema antiincendios** (pese a estar diseñado en el capítulo 11), **licencias de software** (pese a citarse el coste de licencia del hipervisor en el capítulo 15), ni costes recurrentes de **mantenimiento y operación**.

---

## 4. Tarea 3 — Reflexión

* En el capítulo 18 ("Conclusiones"), el equipo realiza una autocrítica directa y práctica comparando su diseño con el estado del arte analizado:
  * **Clasificación alcanzada:** Califican su propio CPD como **Tier II**, reconociendo que la ausencia de doble línea de distribución eléctrica y de redundancia completa en ciertos elementos impide alcanzar niveles superiores.
  * **Problemáticas reales:** Señalan la dificultad de obtener precios reales al por mayor (trabajando con precios minoristas que limitaron severamente el alcance frente a grandes descuentos institucionales), la opacidad de los fabricantes respecto a compatibilidades técnicas detalladas y la carencia de un **equipo multidisciplinar** (al estar compuesto únicamente por informáticos, sin ingenieros eléctricos ni industriales).
  * **Mejoras propuestas:** Identifican como líneas de mejora la adopción de refrigeración directa por armario (descartada por coste), distribución eléctrica modular por rack, doble acometida eléctrica y de red por extremos opuestos del edificio, ampliación de almacenamiento con red dedicada, desdoblamiento de la red evitando el núcleo colapsado, incorporación de equipos dedicados de seguridad (IDS y DMZ) y uso de plataformas de virtualización más estandarizadas en la industria.

---

## 5. Originalidad y temas adicionales

* **Sistema de detección y extinción de incendios:** Capítulo dedicado (cap. 11) al diseño de un sistema automático mediante **agente gaseoso limpio (gas inerte)**, explicando su funcionamiento por desplazamiento de oxígeno sin dañar equipos energizados ni dejar residuos, junto con los componentes físicos de descarga (cilindros, colector a 60 bares, actuadores y boquillas).
* **Automatización industrial mediante PLC:** Uso de un autómata programable para gobernar el grupo electrógeno y centralizar sensores/actuadores, incluyendo su esquema de cableado Ethernet y eléctrico.
* **Guías prácticas de despliegue y montaje:** Inclusión de manuales paso a paso para el montaje físico de los chasis blade, clonación masiva de hipervisores, integración con plataforma cloud IaaS y comandos concretos de configuración de red y cortafuegos.

---

## 6. Valoración útil para preparar un nuevo trabajo

### Puntos fuertes e ideas reutilizables
* **Detalle práctico en sistemas y redes:** Excelente nivel de concreción en el diseño de virtualización, nube privada/pública, segmentación por VLANs, agregación de enlaces LACP y reglas básicas de seguridad perimetral.
* **Dimensionamiento eléctrico estructurado:** Metodología clara para inventariar potencias máximas y calcular el número de SAIs con redundancia N+1 y autonomía mínima.
* **Enfoque de seguridad contra incendios y automatización:** La inclusión de extinción por gas limpio y control mediante PLC aporta valor añadido frente a diseños puramente informáticos.
* **Autocrítica realista:** Las conclusiones identifican con honestidad las limitaciones presupuestarias, de compatibilidad y de perfil técnico.

### Carencias y apartados flojos respecto al enunciado
* **Aspectos formales incompletos:** Faltan el resumen ejecutivo tras el índice, el glosario de acrónimos, la planificación temporal (fechas/hitos) y una sección de anexos.
* **Estado del arte asimétrico:** Carece de tabla comparativa de ventajas y desventajas con criterios homogéneos entre los casos estudiados.
* **Inconsistencias técnicas y de cálculo:** Se observan errores conceptuales puntuales (como confundir kW con kWh en la fórmula de autonomía de los SAIs, contradecirse en las conclusiones afirmando que la fibra tiene "mayor latencia", o extrapolar un cálculo de climatización de 24 m² con PCs e impresoras para obtener 80 kW de refrigeración).
* **Subsistemas incompletos o ausentes:** Falta un sistema de monitorización centralizado (DCIM/SNMP unificado), seguridad física y control de accesos en el diseño propio (CCTV, biometría), cálculo de eficiencia energética (**PUE**), un **diagrama de bloques global unificado**, y coherencia entre lo diseñado y lo presupuestado (omisión en el presupuesto del sistema antiincendios, obra civil y licencias de software).
