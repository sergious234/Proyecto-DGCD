# Resumen Técnico: Pliego de Prescripciones Técnicas — Acometida Eléctrica al Nuevo CPD (UHU)

## 1. Metadatos del documento
- **Título:** Pliego de Prescripciones Técnicas. Suministro e instalación de acometida eléctrica al nuevo CPD de la Universidad de Huelva.
- **Organismo / Unidad:** Universidad de Huelva — Servicio de Infraestructura (redactado por encargo del Servicio de Informática).
- **Fecha:** Junio de 2015.
- **Extensión:** 7 páginas.
- **Contexto y relación con el CPD UHU:** El nuevo edificio del CPD construido en el Campus El Carmen carece de acometida eléctrica. Este pliego define la infraestructura de alimentación eléctrica exterior (Media Tensión, Centro de Transformación, Baja Tensión y Grupo Electrógeno de respaldo) necesaria para dar servicio tanto al nuevo edificio/sala CPD como al CPD existente en el edificio Alan Turing.

---

## 2. Objeto y alcance
- **Objeto:** Contratación del suministro e instalación completa (llave en mano) de un Centro de Transformación (CT), sus acometidas de Media Tensión (MT) y Baja Tensión (BT), y un Grupo Electrógeno automático para el Nuevo CPD de la Universidad de Huelva (Campus El Carmen).
- **Alcance de los trabajos incluidos:**
  - Obra civil y canalizaciones (zanjas, cama de arena, señalización, retirada de tierras y materiales sobrantes).
  - Transporte de equipos a pie de obra.
  - Instalación eléctrica, montaje y conexionado a la red general de MT y a los cuadros de los edificios.
  - Redacción de proyectos técnicos, protocolo de pruebas finales, puesta en marcha, alta y legalización ante los organismos competentes.
- **Fases / Lotes:** No se divide en lotes. Se contempla una ejecución en **dos actuaciones** respecto a la capacidad de transformación: el CT se dimensiona para dos transformadores de 630 kVA, pero en esta primera actuación solo se instala **uno**; el segundo queda pendiente para una segunda actuación como reserva.
- **Exclusiones / No cubierto:** Queda excluido de esta actuación el segundo transformador de 630 kVA. Asimismo, el pliego no cubre las instalaciones interiores del CPD (SAI, distribución eléctrica interna, climatización, cableado estructurado, equipamiento TI, seguridad física ni contraincendios de sala).

---

## 3. Restricciones físicas y de obra civil
- **Emplazamiento exterior:** El CT y el Grupo Electrógeno se instalarán en la parcela colindante al edificio del Nuevo CPD, concretamente entre el edificio y la valla perimetral del Campus El Carmen.
- **Edificio del Centro de Transformación:** Edificio de hormigón prefabricado de dimensiones aproximadas **6,90 × 2,50 m** (~17,25 m² en planta), con capacidad interior para aparamenta de MT-24 kV, cuadro de BT y dos transformadores de 630 kVA. *(No se especifican altura libre ni volumen en m³).*
- **Ubicación y montaje de equipos exteriores:**
  - **Grupo Electrógeno:** Previsto para operar al aire libre con cubierta metálica insonorizada y puertas practicables de acceso. Montado sobre bancada metálica con antivibratorios y juego de *silentblocks* entre bancada y suelo.
  - **Armario de conmutación Red-Grupo:** Se suministra en armario metálico suelto para ubicarlo en el punto más adecuado con el mínimo tendido de líneas de potencia.
- **Canalizaciones y zanjas:**
  - **Red de MT:** Zanja en terreno natural de **1,5 m de profundidad**, con cama de arena para alojamiento de cables de 12/20 kV, cinta de atención/señalización y testigo cerámico, y posterior tapado.
  - **Red de BT:** Líneas subterráneas bajo tubo con su correspondiente obra civil.
  - **Gestión de residuos de obra:** Retirada de tierras sobrantes de excavaciones y restos de materiales.
- **Salas interiores, falso suelo/techo, accesos y cargas estructurales del CPD:** No aplica / no cubierto en este documento.

---

## 4. Requisitos técnicos por subsistema

### 4.1. Procesamiento
No aplica / no cubierto en este documento.

### 4.2. Almacenamiento
No aplica / no cubierto en este documento.

### 4.3. Comunicaciones y cableado estructurado
No aplica / no cubierto en este documento *(salvo el puerto Ethernet RJ45 requerido en el grupo electrógeno para su control y gestión remota vía Intranet/Internet)*.

### 4.4. Climatización
No aplica / no cubierto en este documento.

### 4.5. Subsistema eléctrico (Obligatorio)

#### Previsiones de potencia demandada
- **Nuevo Edificio CPD:** **365 kW** totales, desglosados en:
  - Acometida a sala CPD: **245 kW**.
  - Acometida a edificio: **120 kW**.
- **CPD existente (edificio Alan Turing):** **120 kW**.

#### Centro de Transformación (CT)
- **Envolvente:** Edificio de hormigón prefabricado (~6,90 × 2,50 m) para aparamenta de MT-24 kV, BT y 2 transformadores de 630 kVA (15-20 kV / 400 V).
- **Celdas de MT (24 kV):**
  - 2 uds. Celda entrada-salida de línea con interruptor-seccionador en SF6, mando manual, bobina de apertura, fusibles de señalización de fusión, relé térmico, seccionador de puesta a tierra (p.a.t.), indicadores de presencia de tensión y enclavamientos.
  - 2 uds. Celda ruptofusible de protección de transformadores con interruptor-seccionador en SF6, mando manual, bobina de apertura, fusibles de señalización de fusión, relé térmico, seccionador p.a.t., indicadores de presencia de tensión y enclavamientos.
- **Transformador de potencia:**
  - 1 ud. instalada en esta fase (previsión de una 2.ª unidad como reserva en fase posterior).
  - Tipo interior en baño de aceite mineral (según UNE 21428).
  - Potencia nominal: **630 kVA**. Relación: **20/0,42 kV**. Tensión secundaria en vacío: **420 V**. Tensión de cortocircuito: **4 %**.
- **Puentes de conexión y BT en CT:**
  - 2 juegos de puentes III de cables MT unipolares aislamiento seco RHZ1, 12/20 kV, **95 mm² Al**.
  - 2 juegos de puentes de cables BT unipolares aislamiento seco 0,6/1 kV Al: **3×240 mm²** (fases) y **2×240 mm²** (neutro).
  - 1 cuadro de BT equipado con interruptores automáticos (según esquema unifilar del proyecto).
  - 1 instalación eléctrica de alumbrado en CT y 1 equipo de protección y seguridad.

#### Red de Media Tensión (MT)
- **Arquitectura:** Doble circuito enterrado (entrada y salida al CT para dar continuidad a la red de MT existente en el Campus El Carmen).
- **Conductor:** 6 cables secos tipo RHZ1 de **150 mm²**, aislamiento **12/20 kV**, sobre cama de arena en zanja de 1,5 m.
- **Conexionado:** Empalmes subterráneos de 20 kV con la línea MT existente y conos terminales de MT hacia las celdas del CT.

#### Red de Baja Tensión (BT)
Líneas subterráneas bajo tubo en cobre (Cu):
- **Acometida a Nuevo Edificio CPD:** `3×150 mm² + 95 mm² Cu`.
- **Acometida a Nueva Sala CPD:** `2×(3×150 mm² + 95 mm² Cu)`.
- **Acometida a edificio Alan Turing:** `3×150 mm² + 95 mm² Cu`.
- **Acometida Grupo Electrógeno a Nueva Sala CPD:** `2×(3×150 mm² + 95 mm² Cu)`.

#### Grupo Electrógeno (respaldo de la sala CPD ante fallo de red)
- **Referencia técnica:** Modelo EMV-450 de Electra Molins o similar *(referencia del pliego)*.
- **Potencia y régimen:** Automático insonorizado de **450 kVA / 360 kW** de potencia máxima en servicio de emergencia por fallo de red (ISO 8528-1), con tolerancia de potencia activa de **±2 %**.
- **Motor diésel:** **389 kW** a **1.500 r.p.m.**, regulador electrónico de velocidad, refrigerado por agua con radiador (suministrado con refrigerante al 40 % anticongelante y cárter lleno de aceite), arranque eléctrico y resistencia calefactora con termostato del líquido refrigerante para arranque inmediato.
- **Alternador trifásico:** **450 kVA**, **400/230 V**, **50 Hz**, sin escobillas, regulación electrónica de tensión tipo AREP R-450 *(referencia del pliego)*, capacidad de cortocircuito de **3 veces la intensidad nominal durante 10 s**.
- **Baterías y combustible:**
  - **2 baterías de 12 V y 125 Ah** con cables, terminales y desconectador; cargador electrónico adicional al alternador propio del motor.
  - **Depósito de combustible de 750 litros** con indicador de nivel.
- **Acústica y protecciones mecánicas:** Cubierta metálica insonorizada para exterior con nivel de potencia acústica **LWA = 97 dB(A)** (presión acústica media de **69 dB(A) a 10 m** según Directiva 2000/14/CE), silenciador con flexible, tubo de escape montado y protecciones en elementos móviles.
- **Conmutador de potencia Red-Grupo (en armario metálico independiente):**
  - Conmutador motorizado tetrapolar de **800 A a 400 V**.
  - Circuito de adaptación de señal de conmutación, conexiones de potencia/mando, interruptores automáticos de mando y señal de tensión de red.
  - Interruptor automático y diferencial para servicios auxiliares del grupo (resistencia calefactora y cargador de baterías).
  - Selector de control manual en posiciones **«Automático»**, **«Red»** y **«Grupo»**.

#### SAI (Sistema de Alimentación Ininterrumpida)
No aplica / no cubierto en este documento.

### 4.6. Monitorización, gestión y seguridad
- **Monitorización y control del Grupo Electrógeno (Obligatorio):**
  - Cuadro automático de control que detecta fallo de red, arranca el grupo y controla la conmutación.
  - Pantalla **TFT a color** para visualización de mediciones, alarmas, histórico de eventos y análisis de armónicos.
  - Selector de funcionamiento **«TEST»** para pruebas independientes y suministro manual a carga.
  - **Puerto Ethernet con conector RJ45** y **software de control y gestión** mediante ordenador en local o de forma remota vía red informática (Intranet o Internet).
- **Seguridad eléctrica en CT (Obligatorio):** Equipo de protección y seguridad en el CT, enclavamientos mecánicos/eléctricos, seccionadores de puesta a tierra e indicadores de presencia de tensión en celdas de MT.
- **Control de accesos, CCTV, detección y extinción de incendios, DCIM global:** No aplica / no cubierto en este documento.

---

## 5. Normativas y estándares exigidos
- **Real Decreto 337/2014**, de 9 de mayo (Reglamento sobre condiciones técnicas y garantías de seguridad en instalaciones eléctricas de alta tensión y sus ITCs).
- **Real Decreto 842/2002**, de 2 de agosto (Reglamento Electrotécnico para Baja Tensión — REBT).
- **UNE 21428** (requisitos del transformador de potencia en baño de aceite mineral).
- **ISO 8528-1** (potencia máxima en servicio de emergencia del grupo electrógeno).
- **Directiva 2000/14/CE** (emisiones sonoras en el entorno por máquinas de uso al aire libre).
- **Directiva 2006/42/CE** (seguridad de máquinas).
- **Directiva 2006/95/CEE** (material eléctrico de baja tensión).
- **Directiva 2004/108/CE** (compatibilidad electromagnética).
- **Marcado CE** y certificado de conformidad correspondiente para el grupo electrógeno.
- **Legalización:** Obligación de redactar los proyectos técnicos correspondientes y tramitar el alta y legalización ante los organismos competentes.

---

## 6. Condiciones económicas, plazos, garantías, mantenimiento y entregables
- **Presupuesto de Ejecución** (incluidos gastos generales y beneficio industrial): **141.123,81 €**.
- **Presupuesto de Licitación** (con IVA incluido): **170.758,81 €**.
- **Plazo de ejecución / suministro:** **60 días** (incluye suministro, instalación y puesta en marcha).
- **Entregables exigidos:**
  - Proyectos técnicos de las instalaciones.
  - Protocolo de pruebas finales tras el montaje.
  - Certificado de conformidad CE del grupo electrógeno.
  - Documentación de alta y legalización de puesta en servicio ante los órganos competentes.
- **Garantías, mantenimiento y criterios de evaluación:** No especificados en este documento.
