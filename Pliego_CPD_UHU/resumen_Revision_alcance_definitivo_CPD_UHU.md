# Resumen técnico: Revisión de alcance definitivo – CPD UHU

## 1. Metadatos del documento

- **Título:** *Suministro e Instalación de la Infraestructura Tecnológica para el Centro de Proceso de Datos en el Campus del Carmen de la Universidad de Huelva – Revisión de alcance*.
- **Fecha:** No consta fecha completa en portada ni pie de página. En el cronograma de implantación (pág. 29) figuran hitos fechados sin año (`24/03` para aprobación de planes, `01/08` para fin de trabajos preliminares y `02/10` para fin de adecuación y recepción provisional).
- **Nº de páginas:** 34 páginas.
- **Contexto y relación con el CPD UHU:** Documento de revisión de alcance que actualiza y complementa la oferta técnica original presentada a la Universidad de Huelva (UHU) para la infraestructura tecnológica del CPD del Campus del Carmen. Las modificaciones responden a retrasos en la construcción del edificio y a mejoras funcionales acordadas entre la UHU, la oficina de arquitectura del edificio y el adjudicatario (firmado por Dirección de Proyecto y Dirección del SIC de la UHU, pág. 34).

---

## 2. Objeto y alcance

### Qué cubre
Adecuación tecnológica interior del CPD en edificio de nueva construcción, abarcando:
- **Sistema de racks y confinamiento:** 20 racks de servidores/comunicaciones y 1 sistema de confinamiento de pasillo frío.
- **Instalación eléctrica interior:** 2 cuadros eléctricos independientes (uno por sala técnica), 4 blindobarras, 40 cofres de derivación, 2 SAIs en configuración 1+1 (con reserva para ampliación a 4), cableado de fuerza/señalización y 20 PDUs monitorizadas.
- **Instalación de climatización:** Sistema aire-agua con 2 plantas enfriadoras en cubierta, 4 climatizadoras de precisión en salas técnicas, 2 fancoils para salas técnicas y circuito hidráulico duplicado en PPR.
- **Monitorización y control:** Central de monitorización ambiental/técnica, sensores de Tª/HR, sondas de agua, cámaras de vigilancia y analizadores de red en cabecera.
- **Detección de incendios:** Sistema de detección precoz por aspiración (4 equipos).
- **Control de accesos:** 4 terminales biométricos en puertas y licencia de software de gestión.
- **Servicios asociados:** Plan de mantenimiento preventivo/correctivo durante la garantía, plan de implantación y plan de formación (5 cursos de 4 horas).

### Lotes / Fases
- No se divide en lotes contractuales.
- El cronograma (pág. 29) se organiza en:
  1. **Trabajos iniciales y acopio de materiales** (30 días).
  2. **Fase de Implantación y Despliegue del CPD** (40 días).
  3. **Fase de Validación y Entrega** (5 días).

### Qué queda explícitamente excluido
- **Obra civil, puertas de acceso y suelo técnico** (incluidos en la construcción del edificio; pág. 4).
- **Cableado interior de datos / comunicaciones** (eliminados los enlaces UTP Cat6 y F.O. OM3 respecto a la oferta original; indicado como `n/a` en pág. 5, excluido en pág. 6 y marcado como *"No ejecutado por Telvent"* en el cronograma de pág. 29).
- **Sistema de extinción automática de incendios por gas** (eliminado el agente extintor Novec1230, cilindro, presostato y boquillas; págs. 5–6).
- **Conmutadores ATS / STS en racks** (págs. 6 y 16).
- **Acometida eléctrica de cabecera** (2 transformadores, grupo electrógeno y cuadro de conmutación en caseta, representados en azul en el esquema unifilar de págs. 10–11, pertenecientes al proyecto del edificio).
- **Tercer y cuarto SAI** (representados en rojo en el esquema unifilar de págs. 10–11; no se suministran, aunque se dejan reservas de espacio en salas, canalizaciones y cuadros).

---

## 3. Restricciones físicas y de obra civil

- **Superficie total del CPD:** **220 m²** (ampliada frente a los 156 m² iniciales; pág. 8).
- **Distribución de salas** (pág. 8 y plano visual en pág. 7, repetido en págs. 10, 12 y 23):
  - **2 Salas técnicas (A y B):** Situadas en ambos extremos laterales del recinto, de **~25 m² cada una** (50 m² en total). Están separadas físicamente de la sala IT mediante paramentos verticales de obra para aislar ambientes de climatización y disponen de accesos independientes. En el plano de pág. 7 se observa en cada sala técnica la ubicación de 2 equipos (climatizadoras/SAIs) adosados al tabique divisorio con la sala IT y puerta de acceso propia.
  - **Sala IT:** Área central de **~170 m²**. Aloja **2 filas enfrentadas de 10 racks** (20 racks en total) y cuenta con reserva de espacio para instalar **32 racks adicionales** (hasta 52 racks en total; pág. 8). Visualmente (pág. 7) presenta 6 pilares estructurales en los muros longitudinales (3 superiores y 3 inferiores) y accesos mediante puertas dobles.
- **Dimensiones de racks y pasillo frío:**
  - Racks de **800 mm (ancho) × 1200 mm (fondo)**, sin separación lateral ni puertas delanteras (págs. 6 y 8).
  - Anchura del pasillo frío confinado entre las dos filas de racks: **1200 mm** (pág. 9).
- **Falso suelo y falso techo / canalizaciones:**
  - Se contemplan **dos ambientes: falso suelo y ambiente principal** (pág. 7).
  - Todas las instalaciones de la sala IT discurren **suspendidas del techo** sobre una estructura modular de carril de acero (pág. 9–10) que soporta blindobarras, canalización de datos y tubería de detección de incendios *(nota: en pág. 14 se menciona la distribución por blindobarras bajo suelo técnico, si bien la sección 2.3 de págs. 9–10 fija las instalaciones suspendidas del techo)*.
- **Altura, volumen (m³) y cargas estructurales:** No se especifican cotas de altura libre de sala, m³ ni sobrecargas de uso del forjado. Únicamente constan dimensiones y pesos de equipos:
  - Enfriadoras (pág. 19): **3400 × 1220 × 1640 mm** (L × An × Al); **1384 kg** en vacío (**1620 kg** con kit hidrónico sin agua).
  - Climatizadoras IT (págs. 20 y 22): **1410 × 860 × 1890 mm** (L × F × Al); **374 kg**; sobre bancada regulable de **H = 400 mm**.
- **Ubicación de equipos exteriores:** Las **2 plantas enfriadoras** aire-agua se instalan en la **cubierta** del edificio (pág. 17).
- **Accesos:** **4 puertas** con control de acceso biométrico (págs. 6 y 23).

---

## 4. Requisitos técnicos por subsistema

### 4.1 Procesamiento
No aplica / no cubierto en este documento.

### 4.2 Almacenamiento
No aplica / no cubierto en este documento.

### 4.3 Comunicaciones y cableado estructurado
- **Cableado de datos:** Excluido del alcance (págs. 5, 6 y 29).
- **Racks (obligatorio):** **20 unidades** de **800 × 1200 mm** *(referencia del pliego: Rittal TS-IT)*, en 2 filas de 10, sin laterales ni puertas delanteras (págs. 5–6, 8).
- **Confinamiento de pasillo frío (obligatorio):** **1 sistema** modular, reconfigurable y ampliable sobre pasillo de **1200 mm**, con 2 entradas de doble puerta (batientes o correderas a definir en replanteo sin sobrecoste), sellado perimetral entre estructura y racks, perfilería de aluminio extrusionado lacado en negro y paneles en policarbonato reticular (Lexán) (págs. 8–9).
- **Soportería de techo (obligatorio):** Estructura en carril de acero *(referencia del pliego: Hilti MQ41)* para blindobarras, datos y PCI (pág. 10).

### 4.4 Climatización
- **Estrategia y redundancia (obligatorio):** Sistema aire-agua con redundancia **2N** (diseñado para satisfacer requisitos de **Tier III** y permitir mantenimiento concurrente sin parada mediante **circuito hidráulico duplicado en PPR** unido por termofusión; págs. 17 y 20). En futura ampliación a máxima potencia se requeriría una enfriadora adicional y las 4 climatizadoras pasarían a modo 3+1 (pág. 17).
- **Producción de agua fría (obligatorio):** **2 enfriadoras** aire-agua solo frío en cubierta *(referencia del pliego: Hitecsa EWXA 3501.2 / 3502.1)*:
  - Potencia frigorífica unitaria: **94,9 kW** (27 T.R.); EER **2,62 kW/kW**; ESEER **3,78 kW/kW** (pág. 19).
  - Refrigerante **R410A** (1 circuito, 23,5 kg), 2 compresores Scroll (3 etapas: 0-40-60-100 %), 2 ventiladores axiales EC (caudal **41.600 m³/h**, Ø 800 mm), intercambiador de placas (caudal **16,4 m³/h**, pérdida de carga 48 kPa), tratamiento anticorrosivo aluzinc, kit hidrónico integrado (depósito de inercia **300 l**, vaso de expansión **25 l**) e interfaz TCP/IP (págs. 19–20).
  - Alimentación: 400 V III+N / 50 Hz; potencia absorbida en frío **36,2 kW** (63,7 A); corriente de arranque 256 A (pág. 19).
- **Climatizadoras de precisión Sala IT (obligatorio):** **4 unidades** verticales modulares de agua enfriada *(referencia del pliego: ACP MWVE 154 CW / ACPro Vertical Modular)*, 2 por sala técnica:
  - Capacidad a **32 °C y 30 % HR** con agua E/S **10/15 °C** y caudal **2,50 l/s**: potencia total **50,8 kW**, potencia sensible **50,8 kW** (**SHR 1,00**) (pág. 21).
  - Caudal de aire **10.500 m³/h**; 2 ventiladores radiales EC (1,6 kW/ud); presión estática 20–200 Pa; nivel sonoro **68 dB(A)** (págs. 20–21).
  - Equipamiento: filtros G4, presostatos de flujo y filtros sucios, sondas independientes de Tª y %HR, válvula de 3 vías (DN/Kvs 32/16) con servomotor 0-10V, compuertas motorizadas, plenum portafiltros frontal, bancadas con antivibradores (H=400 mm), control con **MODBUS-RTU RS485** y **RJ45 TCP/IP**, paro/marcha remoto, paro por incendio y salidas por contacto seco (págs. 21–22).
- **Climatización de salas técnicas (obligatorio):** **2 fancoils** adicionales *(referencia del pliego: Airwell VH2N-07 2T)*, uno por sala técnica (págs. 5 y 17).
- **Esquema hidráulico (pág. 18, diagrama):** Doble circuito en paralelo desde Chiller A y Chiller B con válvulas de corte, equilibrado, retención, filtros, manguitos antivibratorios, termómetros, manómetros, válvulas de seguridad/reductora, contador de agua y purgadores hacia UTA 1–4 y Fancoils 1–2 en cada circuito.

### 4.5 Subsistema eléctrico
- **Topología (obligatorio):** Dos cadenas independientes (Sala técnica A y Sala técnica B) en configuración redundante **1+1**, con reserva de espacio, canalizaciones y cuadros para duplicar potencia hasta **160 kVA** por sala técnica en 1+1 (págs. 6, 10–12).
- **Cuadros eléctricos (obligatorio):** **2 cuadros** independientes *(referencia del pliego: Schneider Prisma)* con aparamenta modular de montaje/desmontaje en caliente, divididos en Panel Principal y Panel de Cargas Críticas (pág. 14).
  - Características técnicas (pág. 15): tensión de empleo hasta **420 V**, aislamiento hasta **1000 V**, corriente asignada hasta **400 A**, juego de barras vertical de cobre hasta **400 A**, Icw **85 kAeff/1 s**, Ipk **127 kA**, 50/60 Hz.
  - En el esquema unifilar (pág. 11) constan interruptores generales de **400 A** (Pdc 35 kA), limitadores de sobretensión, salidas para climatizadoras (40 A / 63 A), enfriadoras (125 A), PCI (16 A), SAIs y bypass de conmutación en carga (400 A).
- **SAI / UPS (obligatorio):** **2 unidades** (1 por sala técnica) de **80 kVA / 72 kW** nominales, tecnología **On-Line doble conversión**, con **10 minutos de autonomía a plena carga** *(referencia del pliego: Schneider-APC Galaxy 5500 80 kVA)* (pág. 12).
  - Parámetros eléctricos (págs. 12–14): entrada/salida **400 V 3PH** (45–65 Hz entrada; 50/60 Hz ±3 Hz salida); eficiencia a plena carga **93,4 %**; THD tensión salida **< 1 %** (lineal) / **< 2,5 %** (no lineal); THD entrada **< 3 %** a plena carga; factor cresta 3:1; sobrecarga 125 % (10 min) y 150 % (60 s); bypass estático y de mantenimiento incorporados; disyuntor de entrada 30 kA (116 A máx.).
- **Distribución en sala IT y PDUs (obligatorio):**
  - **4 blindobarras** *(referencia del pliego: Schneider Canalis 160)* —dos por fila de racks (SAI A y SAI B)— y **40 cofres** de inserción en caliente con 40 circuitos monofásicos de **32 A** protegidos con diferenciales superinmunizados **clase A Si** (págs. 5, 11–12).
  - **20 PDUs** monitorizadas (2 por rack para 10 racks; Zero U, **32 A**, 230 V, entrada IEC 309 32A 2P+E con cable de 3 m, salidas **20× IEC 320 C13 + 6× IEC 320 C19**) *(referencia del pliego: Rittal Metered PDU 32A)* (págs. 5–6, 16–17).
- **Cableado y tomas auxiliares (obligatorio):** Manguera **RZ1-K (AS) 0,6/1 kV** para fuerza; unifilares de 1 mm² **ES07Z1-K** en tubo TM+PVC para señalización; mínimo 2 tomas Schuko de corriente no estabilizada color blanco (pág. 16).
- **Medida eléctrica (obligatorio):** **1 analizador de red** en cabecera de cuadro *(referencia del pliego: Schneider PM810)* con lectura en tiempo real de V, I, potencia activa/reactiva/aparente, kWh/kvarh y THDu%/THDi%, con opción de pasarela RS485/Ethernet web *(opcional)* (pág. 15).

### 4.6 Monitorización, gestión y seguridad
- **Monitorización ambiental y técnica (obligatorio):** **1 central** con servidor web integrado *(referencia del pliego: Schneider-APC NetBotz 570 / NBRK570)*, **6 sensores de temperatura/humedad**, **2 sensores de pérdida de agua** *(nota: la tabla comparativa de pág. 5 indica 4 sondas de agua, mientras que el alcance concreto de pág. 23 especifica 2)* y **2 cámaras de vigilancia** (tabla pág. 5). Soporta hasta 12 pods, 72 sensores universales, 4 cámaras red + 4 USB y protocolos DHCP, DNS, HTTP, HTTPS, SMTP, SOCKS y TCP/IP (págs. 22–23).
- **Detección de incendios (obligatorio):** **4 detectores precoces por aspiración** de 1 zona con 1 toma *(referencia del pliego: VESDA Laserfocus 250)*: 2 en sala IT (con trazado perimetral y por filas de racks según plano de pág. 23) y 1 en cada sala técnica. Extinción automática excluida (págs. 5–6, 23).
- **Control de accesos (obligatorio):** **4 terminales biométricos** de huella dactilar y presencia con servidor web interno *(referencia del pliego: ZkSoftware IN01-EM / IN01A)* —uno por puerta— y **1 licencia de software** de gestión *(referencia del pliego: ZkTimeLite)* (págs. 5, 23–24).

---

## 5. Normativas y estándares exigidos

- **Tier III (Uptime Institute):** Criterio de diseño de los subsistemas eléctrico y de climatización (disponibilidad, redundancia 2N / 1+1 y mantenimiento concurrente sin parada; pág. 17).
- **UNE-EN 60439.1, CEI 439.1, CEI 529:** Normas de conformidad para cuadros eléctricos y elementos de conexionado (pág. 15).
- **EUROVENT:** Estándar de referencia para las prestaciones de las plantas enfriadoras (pág. 19).
- *(Nota: No se citan explícitamente en este documento TIA-942, ASHRAE, REBT, CTE ni RITE).*

---

## 6. Condiciones económicas, plazos, garantías, mantenimiento y entregables

- **Condiciones económicas y criterios de evaluación:** No incluidos en este documento.
- **Plazos de entrega de material principal (pág. 27):**
  - **3 semanas:** Terminales de control de accesos.
  - **4 semanas:** Racks, PDUs, equipo de monitorización, sensores Tª/HR, sondas de agua, cámaras y detectores de incendios.
  - **5 semanas:** Confinamiento de pasillo, cuadros eléctricos, blindobarras, cofres, SAIs, climatizadoras IT y fancoils de salas técnicas.
  - **6 semanas:** Enfriadoras.
- **Lugar de entrega (pág. 28):** Almacenes dispuestos por la UHU hasta la finalización de la obra civil del edificio, procediéndose posteriormente al traslado a su ubicación definitiva.
- **Cronograma de implantación (pág. 29):**
  - Duración total: **139 días** (aprox. 8 meses).
  - Hitos principales: Aprobación Plan de Proyecto y Plan de Seguridad y Salud (`24/03`), acopio de materiales (30 días), fin de trabajos preliminares (`01/08`), Fase de Implantación y Despliegue (**40 días**: canalizaciones 10 d, eléctrica 24 d, racks/PDU 7 d, PCI 10 d, climatización 17 d, monitorización 11 d; cableado de comunicaciones de 10 d no ejecutado por el adjudicatario), Fase de Validación y Entrega (**5 días**: plan de pruebas 1 semana) y fin de adecuación / acta de recepción provisional / inicio de garantía (`02/10`).
- **Garantías (págs. 6 y 30):** **2 años** para todo el equipamiento y trabajos realizados; para el equipamiento depositado en almacén, el cómputo de la garantía se inicia desde su entrega en el mismo.
- **Mantenimiento (págs. 25–26):**
  - **Supervisión prioritaria (primeros 2 meses post-entrega):** 1 visita mensual in situ, supervisión remota diaria y resolución de incidencias.
  - **Preventivo durante garantía:**
    - *Eléctrico:* 2 revisiones/año (limpieza, reapriete de bornas, termografías, calidad de suministro y reparto de fases).
    - *SAI:* 1 revisión/año (al año de puesta en marcha y al finalizar la garantía).
    - *Climatización:* 1 revisión/año para enfriadoras; 1 revisión semestral para climatizadoras.
    - *Detección de incendios:* 1 visita/año (revisión y cambio de filtro si procede).
    - *Monitorización y control de accesos:* 1 revisión/año (funcionamiento y protocolo de pruebas de alarmas).
  - **Correctivo:** Recepción de incidencias **24×7** y atención en modalidad **8×5 NBD**.
- **Entregables y formación (págs. 31–34):**
  - **Documentación:** Manuales de operación y uso, y documentación de mantenimiento de todos los sistemas instalados.
  - **Plan de formación:** **5 cursos de 4 horas** cada uno (20 horas totales) para personal técnico de sistemas y de mantenimiento: (1) Instalación eléctrica, (2) Racking y cableado de datos, (3) Protección contra incendios, (4) Climatización y (5) Control de instalaciones.
