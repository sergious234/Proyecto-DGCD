# Resumen General Consolidado — Proyecto CPD Universidad de Huelva (UHU)

> **Criterio de prevalencia:** Este documento consolida los requisitos vigentes de los cuatro documentos del expediente tomando como **referencia prevalente la *Revisión de alcance definitivo CPD UHU* (2018)** en todo lo que modifica o actualiza respecto al pliego base del CPD (*Pliego_CPD.pdf*, fecha interna 2010). Se mantienen integrados los alcances específicos de **acometida eléctrica exterior** (*Prescripciones Técnicas.pdf*, junio 2015) y **cableado de campus y edificio** (*Pliego_InstalaciónCPD.pdf*, fecha interna 2013) en aquello que no entra en conflicto con la revisión de 2018.

---

## 1. Objeto, alcance y exclusiones

### Alcance global consolidado
El proyecto dota al Servicio de Informática y Comunicaciones (SIC) de la UHU de un **nuevo Centro de Proceso de Datos (CPD)** en el edificio *Centro de Redes y Comunicaciones Científicas* (anexo al edificio Alan Turing, Campus del Carmen), abarcando cuatro ámbitos complementarios:

1. **Infraestructura tecnológica interior del CPD (vigente según Rev. 2018):**
   - Suministro, instalación, puesta en marcha y mantenimiento durante garantía de: **20 racks** con **confinamiento de pasillo frío**, **instalación eléctrica interior** (2 cuadros, 2 SAIs 1+1, 4 blindobarras, 40 cofres, 20 PDUs), **climatización aire-agua 2N** (2 enfriadoras en cubierta, 4 climatizadoras de precisión, 2 fancoils y circuito hidráulico duplicado), **monitorización ambiental/técnica**, **detección precoz de incendios por aspiración**, **control de accesos biométrico** y **formación** (5 cursos de 4 h).
2. **Acometida eléctrica exterior (junio 2015):**
   - Suministro e instalación llave en mano de **Centro de Transformación (CT)** prefabricado, acometidas subterráneas de **Media Tensión (MT)** y **Baja Tensión (BT)**, **Grupo Electrógeno automático de 450 kVA** y armario de conmutación Red-Grupo de 800 A para alimentar al nuevo edificio/sala CPD y al CPD existente de Alan Turing.
3. **Infraestructura de cableado de campus y edificio anexo (fecha interna 2013):**
   - Anillo troncal y red de acceso en **fibra óptica a 10 Gbps** en el Campus del Carmen, obra civil de canalizaciones exteriores y arquetas, cableado estructurado Cat. 6a (**120 tomas RJ45** y 1 rack de 42U) del edificio *Centro de Redes y Comunicaciones Científicas*, interconexión de fibra OM3/SM en el CPD y **bolsa de 500 horas** post-proyecto.
4. **Equipamiento activo de red de acceso CPD (pliego base 2010, no cubierto en 2013/2018):**
   - Electrónica de red con 300 puertos 100/1000 Mbps y enlace troncal 10 Gbps compatible con la red UHU (ver Sección 6 sobre evolución de alcance).

### Exclusiones explícitas vigentes
- **Obra civil interior, cerramientos, puertas y suelo técnico** del nuevo CPD (ejecutados dentro de la obra del edificio; Rev. 2018 y Pliego CPD).
- **Cableado interior de datos/comunicaciones del CPD** dentro del contrato de adecuación tecnológica de 2018 (eliminados los enlaces UTP Cat6 y F.O. OM3; ejecutados por separado conforme al pliego de cableado de 2013).
- **Extinción automática de incendios por gas** (eliminado el sistema Novec1230 en Rev. 2018).
- **Conmutadores ATS / STS en racks** (excluidos en Rev. 2018 frente al pliego base).
- **3.º y 4.º SAI** (no se suministran en Rev. 2018; solo se dejan reservas físicas y en cuadros).
- **2.º transformador de 630 kVA** en el CT (excluido de la 1.ª actuación de acometida eléctrica; queda en reserva).
- **Racks de servidores existentes** y **electrónica de red activa** en el pliego específico de cableado (2013).

---

## 2. Restricciones físicas y de obra civil

### Nuevo CPD (Campus del Carmen — Rev. 2018 vigente)
- **Superficie total:** **220 m²** (ampliada desde los 156 m² de 26 × 6 m del pliego base).
- **Distribución de salas (plano pág. 7 Rev. 2018):**
  - **Sala IT central:** **~170 m²**. Aloja **2 filas enfrentadas de 10 racks** (20 racks en total) con pasillo frío confinado de **1200 mm** de ancho y reserva de espacio para **32 racks adicionales** (hasta 52 racks). Presenta 6 pilares estructurales en los muros longitudinales y accesos por puertas dobles.
  - **2 Salas técnicas (A y B):** En ambos extremos laterales, de **~25 m² cada una** (50 m² totales), separadas de la sala IT por tabiques de obra para aislar ambientes térmicos, con acceso propio.
- **Dimensiones de racks:** **800 mm (ancho) × 1200 mm (fondo)**, sin paneles laterales ni puertas delanteras.
- **Falso suelo y falso techo / canalizaciones interiores:**
  - Altura útil interior del pliego base: **2,60 m**, con falso suelo de **50 cm** y falso techo practicable de **40 cm** (Rev. 2018 no especifica cotas de altura ni m³).
  - Dos ambientes térmicos: falso suelo y ambiente principal.
  - Canalizaciones de sala IT (blindobarras, datos y PCI) **suspendidas del techo** sobre estructura modular de carril de acero *(nota: Rev. 2018 pág. 14 menciona puntualmente blindobarras bajo suelo técnico, pero la sección de implantación págs. 9–10 fija el tendido aéreo sobre techo)*.
- **Accesos:** Sin ventanas ni acceso directo desde el exterior; puerta principal de **150 cm** de ancho (pliego base) y **4 puertas con control biométrico** (Rev. 2018).
- **Equipos exteriores y cargas:** **2 enfriadoras** en la **cubierta** del edificio (3400 × 1220 × 1640 mm; **1384 kg** en vacío / **1620 kg** con kit hidrónico sin agua). Climatizadoras interiores de 1410 × 860 × 1890 mm (**374 kg**) sobre bancada de **H = 400 mm**.

### Parcela exterior eléctrica (Acometida 2015)
- **Emplazamiento:** Parcela colindante entre el edificio del Nuevo CPD y la valla perimetral del Campus.
- **Centro de Transformación:** Edificio de hormigón prefabricado de **~6,90 × 2,50 m** (~17,25 m²) para aparamenta MT-24 kV, cuadro BT y hasta 2 transformadores de 630 kVA.
- **Grupo Electrógeno:** Al aire libre en cubierta metálica insonorizada sobre bancada con antivibratorios/*silentblocks*; armario de conmutación independiente cercano al punto de mínimo tendido.
- **Zanjas:** Red MT en zanja de **1,5 m** de profundidad con cama de arena, cinta señalizadora y testigo cerámico; BT subterránea bajo tubo.

### Campus y edificio anexo (Cableado 2013)
- **Canalizaciones exteriores nuevas:** **150 m + 25 m** en acceso a ETSI (terreno sin urbanizar) y **50 m + 1 nueva arqueta** en acometida al Nuevo CPD (zona ajardinada), todas con **4 tubos de Ø 110 mm**. Posible saneamiento de canalizaciones antiguas en desuso.
- **Edificio "Centro de Redes y Comunicaciones Científicas":** Planta Baja (cota +1,05 m, sala CPD y despachos) y Planta Primera (cota +4,60 m, despachos y sala específica de `Rack Comunicaciones` junto a escalera derecha).
- **Ventana de obra en campus:** Cortes de servicio restringidos a horario no laboral o mes de agosto.

---

## 3. Requisitos técnicos por subsistema

### 3.1. Procesamiento y Almacenamiento
- **No aplica / no cubierto** en ninguno de los cuatro documentos (no se licitan servidores, cabinas de almacenamiento ni software de virtualización).

### 3.2. Comunicaciones y cableado estructurado
- **Racks y confinamiento en CPD (Rev. 2018):**
  - **20 racks** de **800 × 1200 mm** *(referencia del pliego: Rittal TS-IT)*, sin laterales ni puertas frontales, en 2 filas de 10.
  - **1 sistema de confinamiento de pasillo frío** de **1200 mm** de ancho, modular/ampliable, con 2 puertas dobles (batientes o correderas), perfilería de aluminio lacado en negro y paneles de policarbonato reticular (Lexán).
  - Soportería de techo en carril de acero *(referencia del pliego: Hilti MQ41)*.
- **Interconexión de fibra óptica en CPD (Pliego cableado 2013):**
  - Desde el **Rack Fibra** central (equipado con **26 paneles de 24 conectores SC** = 624 conectores SC):
    - **18 tiradas** de **24 fibras OM3** hacia los 18 racks de servidores (1 panel de 24 SC + pasahilos por rack).
    - **1 tirada** de **3×24 fibras OM3 + 3×24 fibras SM** (144 fibras) hacia la sala de comunicaciones de Alan Turing.
    - **1 tirada** de **1×24 fibras OM3 + 1×24 fibras SM** (48 fibras) hacia el rack de comunicaciones del edificio anexo.
- **Cableado del edificio anexo (Pliego cableado 2013):**
  - **120 tomas RJ45 UTP Cat. 6a** (cajas dobles + 2 simples para WiFi), llave en mano con latiguillos, todo de un único fabricante/serie con **garantía de 15 años**.
  - **1 rack de comunicaciones 42U (800 × 800 mm)** en Planta Primera con extracción superior forzada y regleta de al menos 10 tomas Schuko.
  - Certificación completa Cat. 6a (herramienta tipo Fluke *(referencia del pliego)*), etiquetado y planos tipo AutoCAD *(referencia del pliego)*.
- **Subsistema de Campus (Pliego cableado 2013):**
  - **Anillo troncal 10 Gbps:** Nuevo CPD (Anexo Alan Turing) – ETSI – Pérez Quintero.
  - **Red de acceso 10 Gbps:** **11 edificios obligatorios** (y hasta **5 edificios adicionales** como mejora valorable).
  - **Cable de exterior:** Mangueras de **≥12 fibras** con armadura de acero corrugado, protección antirroedores, antihumedad, libre de halógenos y protección UV, compatibles con 10G Ethernet.
- **Electrónica de red (Pliego base 2010):** 300 puertos 100/1000 Mbps, enlace troncal 10 Gbps, conmutación sin bloqueo al 100 % de ocupación y compatibilidad total con la red UHU (opcional: KVM 32 puertos).

### 3.3. Climatización (Rev. 2018 vigente)
- **Estrategia y redundancia:** Sistema **aire-agua con redundancia 2N** (criterio **Tier III**, mantenimiento concurrente sin parada) y **circuito hidráulico duplicado en PPR** termofusionado. Previsión de ampliación futura añadiendo una 3.ª enfriadora y pasando a 3+1 climatizadoras.
- **Consignas:** En pliego base: **22 °C ± 3 °C** y **50 % ± 10 % HR** en pasillo frío. En Rev. 2018 las climatizadoras se especifican a **32 °C y 30 % HR** en retorno con agua E/S **10/15 °C** (caudal 2,50 l/s) y **SHR = 1,00**.
- **Producción de agua fría:** **2 enfriadoras** aire-agua solo frío en cubierta *(referencia del pliego: Hitecsa EWXA 3501.2 / 3502.1)*: **94,9 kW** frigoríficos c/u (27 T.R.), EER 2,62, ESEER 3,78, R410A (23,5 kg), 2 compresores Scroll (3 etapas), 2 ventiladores axiales EC (41.600 m³/h), depósito inercia **300 l**, vaso expansión **25 l**, 400 V III+N (**36,2 kW** absorbidos, 63,7 A), TCP/IP.
- **Climatizadoras de precisión Sala IT:** **4 unidades** verticales modulares *(referencia del pliego: ACP MWVE 154 CW / ACPro Vertical Modular)*, 2 por sala técnica: **50,8 kW** sensibles c/u, **10.500 m³/h**, 2 ventiladores EC, filtros G4, válvula 3 vías, **MODBUS-RTU RS485 + RJ45 TCP/IP**, paro por incendio.
- **Salas técnicas:** **2 fancoils** *(referencia del pliego: Airwell VH2N-07 2T)*, 1 por sala técnica.

### 3.4. Subsistema eléctrico
- **Acometida exterior, CT y Grupo Electrógeno (Pliego 2015):**
  - **Previsión de potencia:** **365 kW** para Nuevo Edificio CPD (245 kW sala CPD + 120 kW edificio) + **120 kW** para CPD Alan Turing.
  - **Red MT:** Doble circuito enterrado (6 cables RHZ1 150 mm², 12/20 kV).
  - **CT prefabricado:** 2 celdas entrada-salida + 2 celdas ruptofusibles SF6 (24 kV); **1 transformador de 630 kVA** (20/0,42 kV, aceite mineral UNE 21428; hueco para 2.º transformador en reserva); cuadro BT.
  - **Red BT subterránea (Cu):** `2×(3×150 + 95 mm²)` para sala CPD y para línea Grupo–sala CPD; `3×150 + 95 mm²` para edificio CPD y Alan Turing.
  - **Grupo Electrógeno:** Automático insonorizado de exterior *(referencia del pliego: Electra Molins EMV-450)*, **450 kVA / 360 kW** emergencia (ISO 8528-1), motor diésel 389 kW a 1500 rpm, alternador 400/230 V 50 Hz, 2 baterías 12 V 125 Ah, depósito **750 l**, **LWA 97 dB(A)** (69 dB(A) a 10 m), puerto **RJ45 Ethernet** y **conmutador motorizado Red-Grupo tetrapolar 800 A / 400 V**.
- **Distribución interior CPD y SAI (Rev. 2018 vigente):**
  - **Topología:** **2 cadenas independientes** (Sala A y Sala B) en redundancia **1+1** (criterio **Tier III**), preparadas para ampliar a **160 kVA** por sala (reserva para 3.º y 4.º SAI).
  - **Cuadros eléctricos:** **2 cuadros** *(referencia del pliego: Schneider Prisma)* con aparamenta extraíble en caliente (400 A, Icw 85 kAeff/1 s, Ipk 127 kA, bypass de conmutación 400 A, salidas climatización 40/63 A, enfriadoras 125 A, PCI 16 A) + **1 analizador de red** *(referencia del pliego: Schneider PM810)*.
  - **SAI:** **2 unidades** On-Line doble conversión de **80 kVA / 72 kW** c/u *(referencia del pliego: Schneider-APC Galaxy 5500)*, **10 min de autonomía** a plena carga, 400 V 3PH, eficiencia **93,4 %**, THD salida <1 %/<2,5 %.
  - **Distribución a racks y PDUs:** **4 blindobarras** *(referencia del pliego: Schneider Canalis 160)* (2 por fila de racks), **40 cofres** de inserción en caliente de **32 A** con diferencial superinmunizado **clase A Si**, y **20 PDUs monitorizadas** Zero U de 32 A (2 por rack para 10 racks, **20× C13 + 6× C19**) *(referencia del pliego: Rittal Metered PDU 32A)*. Cableado fuerza **RZ1-K (AS) 0,6/1 kV** y señalización **ES07Z1-K**.

### 3.5. Monitorización, gestión y seguridad (Rev. 2018 vigente)
- **Monitorización ambiental/técnica:** **1 central web** *(referencia del pliego: Schneider-APC NetBotz 570)*, **6 sensores Tª/HR**, **2 sondas de agua** *(4 en tabla comparativa pág. 5; 2 en alcance pág. 23)*, **2 cámaras de vigilancia** y soporte DHCP/HTTPS/SMTP/TCP-IP (además de gestión SNMP y alertas email/SMS exigidas en pliego base, y control remoto RJ45 del grupo electrógeno).
- **Detección de incendios:** **4 detectores precoces por aspiración** *(referencia del pliego: VESDA Laserfocus 250)*: 2 en sala IT (perímetro y filas de racks) y 1 en cada sala técnica. **Sin extinción automática por gas**.
- **Control de accesos:** **4 terminales biométricos** de huella dactilar *(referencia del pliego: ZkSoftware IN01-EM/IN01A)* en las 4 puertas + **1 licencia software** *(referencia del pliego: ZkTimeLite)*.

---

## 4. Normativas y estándares exigidos

- **Diseño CPD:** Criterio **Tier III (Uptime Institute)** en climatización y electricidad (Rev. 2018).
- **Eléctrica y máquinas (Acometida 2015 y Rev. 2018):** **RD 337/2014** (Alta Tensión), **RD 842/2002 (REBT)**, **UNE 21428** (transformador en aceite), **UNE-EN 60439.1 / CEI 439.1 / CEI 529** (cuadros), **ISO 8528-1** (grupo electrógeno), **Marcado CE** y Directivas **2000/14/CE** (ruido), **2006/42/CE** (máquinas), **2006/95/CEE** (BT) y **2004/108/CE** (CEM).
- **Climatización:** Estándar **EUROVENT** en enfriadoras (Rev. 2018).
- **Comunicaciones y documentación:** Estándares habituales **Cat. 6a** (certificación), protocolos **SNMP / Ethernet / TCP-IP / MODBUS-RTU** y entrega documental en **ISO/IEC ODF / PDF**.
- *(No se citan explícitamente TIA-942, ASHRAE, CTE ni RITE en ninguno de los 4 documentos).*

---

## 5. Condiciones económicas, plazos, garantías, mantenimiento y criterios

| Concepto | Infraestructura CPD (Base 2010 / Rev. 2018) | Cableado Campus y Edificio (2013) | Acometida Eléctrica y Grupo (2015) |
|---|---|---|---|
| **Presupuesto** | 600.000 € (sin IVA, pliego 2010) | 140.000 € (sin IVA) | 141.123,81 € ejec. / 170.758,81 € (con IVA) |
| **Plazo de ejecución** | **139 días** (Rev. 2018: acopio 30 d + despliegue 40 d + validación 5 d; pliego 2010 fijaba 3 meses) | Sin plazo fijo; seguimiento semanal (cortes fuera de horario o agosto) | **60 días** (suministro, montaje y puesta en marcha) |
| **Garantía** | **2 años** (inicia en entrega en almacén UHU en Rev. 2018; respuesta **8×5 NBD**, recepción **24×7**) | **2 años** instalación (NBD in-situ; ampliable +24 m) + **15 años** fabricante Cat. 6a | No especificado |
| **Mantenimiento** | 2 meses iniciales supervisión prioritaria (1 visita/mes) + preventivo anual/semestral por subsistema | Bolsa de **500 horas** post-proyecto | No especificado |
| **Formación / Entregables** | Manuales + **5 cursos × 4 h** (20 h totales) | Planos AutoCAD, OTDR, certificaciones Cat. 6a y garantía fabricante | Proyectos técnicos, protocolo pruebas, CE y legalización oficial |
| **Criterios valoración** | 45 % Técnica / 40 % Económica / 15 % Servicios (pliego 2010) | 35 % Técnica / 10 % Servicios / 40 % Económica / 5 % Edificios / 10 % Garantía | No especificado |

---

## 6. Dependencias, evolución del alcance y contradicciones entre documentos

### Dependencias técnicas entre documentos
1. **Acometida eléctrica (2015) → CPD interior (Rev. 2018):** El CPD interior de 2018 excluye expresamente la acometida de cabecera (transformadores, grupo electrógeno y cuadro de conmutación en caseta), que dependen del proyecto de acometida eléctrica de 2015 (CT de 630 kVA + Grupo de 450 kVA).
2. **Cableado de campus/edificio (2013) ↔ CPD interior (Rev. 2018):** La revisión de 2018 excluye explícitamente el cableado interior de datos/comunicaciones (`No ejecutado por Telvent`), por lo que la interconexión de fibra OM3/SM entre los 18 racks de servidores, el Rack Fibra, el rack de Alan Turing y el rack del edificio anexo depende del pliego de cableado de 2013.
3. **Obra civil del edificio (externa) → Todos:** El acceso al CPD, el suelo técnico, los tabiques de salas técnicas y las acometidas constructivas deben estar finalizados antes del despliegue; por retrasos en la obra civil, la Rev. 2018 prevé entrega inicial de equipos en almacén UHU.

### Contradicciones y cambios entre pliegos anteriores y Rev. 2018 (prevalece Rev. 2018)

| Aspecto | Pliego Base CPD (2010) / Otros | Revisión de Alcance Definitivo (2018 — Vigente) |
|---|---|---|
| **Superficie y distribución** | 156 m² diáfanos (26 × 6 m) | **220 m²**: Sala IT (~170 m²) + **2 salas técnicas** (~25 m² c/u), capacidad hasta 52 racks |
| **Dimensiones de racks** | 750–800 × 1000–1100 mm, 42U, con puertas de rejilla | **800 × 1200 mm**, sin laterales ni puertas frontales (confinamiento pasillo frío 1200 mm) |
| **SAI / Potencia eléctrica** | 1 SAI ≥ **110 kVA** (10 min), ampliación en caliente | **2 SAIs 80 kVA / 72 kW** en **1+1** (10 min), reserva hasta 4 SAIs (160 kVA 1+1) |
| **Conmutación en rack (ATS)** | ATS obligatorio en racks para equipos monofuente | **Excluido** (eliminado ATS/STS; 2 PDUs monitorizadas por rack en 10 racks) |
| **Distribución eléctrica sala** | Cableado desde cuadro a racks | **4 blindobarras** aéreas/suspendidas + 40 cofres 32 A |
| **Climatización y consignas** | Redundante; alimentada por grupo (no SAI); **22 °C ± 3 °C, 50 % ± 10 % HR** | **2N aire-agua** (Tier III): 2 enfriadoras 94,9 kW en cubierta + 4 UTA 50,8 kW (32 °C / 30 % HR retorno, SHR 1,00) + 2 fancoils |
| **Cableado de datos en CPD** | Incluido (≥300 equipos a 1/10 Gbps + electrónica de red) | **Excluido** del contrato de adecuación (cubierto en pliego de cableado 2013; electrónica de red queda sin cubrir en 2013/2018) |
| **Seguridad y PCI** | No especificados (solo monitorización web/SNMP/SMS/email) | Añade **4 detectores aspiración** (extinción gas excluida), **4 biométricos**, 2 cámaras, 6 Tª/HR y 2–4 sondas agua |
| **Acometida CT (2015 vs 2018)** | Pliego 2015: 1 transformador instalado + 1 hueco reserva | Esquema unifilar Rev. 2018 dibuja **2 transformadores** en cabecera (fuera de alcance) |
| **Plazo de ejecución** | Máximo **3 meses** (pliego 2010) | **139 días** totales (~8 meses de calendario incluyendo acopio y validación) |
