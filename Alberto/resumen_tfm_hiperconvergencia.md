# Resumen del TFM: Evolución de una Cloud de Servicios Provinciales hacia la Hiperconvergencia

---

## 1. Metadatos

| Campo | Detalle |
|---|---|
| **Título** | *Evolución de una Cloud de Servicios Provinciales: hacia la Hiperconvergencia* |
| **Autor** | Antonio Galán Obregón |
| **Consultor / Tutor** | Félix Freitag |
| **Titulación** | Máster en Ingeniería Informática |
| **Área del Trabajo Final** | Sistemas Distribuidos |
| **Institución académica** | No especificada explícitamente en portada (formato de ficha/PEC y referencias a UOC en la memoria) |
| **Fecha de entrega** | Junio de 2020 (`06/2020`) |
| **Inicio / Planificación** | 25 de febrero de 2020 (segundo semestre del curso 2019/2020), estructurado en 5 hitos |
| **Licencia** | Creative Commons Reconocimiento-NoComercial-SinObraDerivada 3.0 España |
| **Palabras clave** | Hiperconvergencia, Virtualización, Cloud, Sistemas |
| **Contexto organizativo** | Cloud provincial **CADI** (*Comunicaciones, Aplicaciones, Datos, Integración*), orientada a prestar servicios TIC centralizados a los ayuntamientos de la provincia (con referencias en el texto a Diputación, EPICSA y municipios de la provincia de Cádiz como Ubrique, Barbate, Grazalema, etc.) |

---

## 2. Objetivos

### Objetivo general
Demostrar las ventajas que ofrece la **hiperconvergencia (HCI)** para evolucionar una *cloud* de servicios públicos provinciales —actualmente basada en virtualización tradicional— hacia una arquitectura convergente con mayor rendimiento, disponibilidad, escalabilidad y eficiencia operativa.

### Objetivos específicos
1. **Estudiar y comparar las principales soluciones de hiperconvergencia del mercado** (VMware vSAN / Dell EMC VxRail, Nutanix y HPE SimpliVity).
2. **Describir la arquitectura actual y los servicios ofrecidos** (IaaS, PaaS y SaaS), identificando los problemas técnicos, operativos y económicos detectados.
3. **Demostrar las ventajas de la hiperconvergencia** y analizar su impacto en la evolución de la *cloud* provincial (migración, automatización, almacenamiento distribuido y gestión/soporte centralizado).

### Enfoque y limitaciones metodológicas
El trabajo se apoyó en el análisis documental de las plataformas de los fabricantes y en **demos interactivas oficiales** (en concreto el centro de demos de Dell EMC VxRail). Inicialmente, el Hito 4 preveía realizar pruebas reales en un entorno de *testing* del fabricante, pero **la crisis de la COVID-19 y la paralización de los procedimientos de contratación impidieron ejecutarlas**, sustituyéndose por demostraciones interactivas web.

---

## 3. Estado del arte y arquitectura de partida

### 3.1 Concepto de hiperconvergencia (estado del arte)
La **Infraestructura Hiperconvergente (HCI)** unifica en un único sistema gestionado por software:
- **Computación** (CPU/RAM virtualizadas),
- **Almacenamiento definido por software (SDS)** distribuido en los discos locales de los nodos,
- **Conectividad y virtualización de red**.

Frente a la **virtualización tradicional / infraestructura convergente** —donde cómputo, almacenamiento externo (SAN/NAS) y red son componentes discretos y separables—, en HCI los elementos no se separan, se integran en el propio hipervisor (o en una capa software estrechamente acoplada) y escalan horizontalmente añadiendo nodos en clúster.

Aunque inicialmente la HCI nació orientada a **VDI** (escritorios virtuales), su flexibilidad la ha extendido a cargas de CPD generalistas: bases de datos Oracle/SQL Server (50 %), servicios de archivo e impresión (40 %), colaboración como Exchange/SharePoint (38 %), escritorio virtual (34 %), software comercial empaquetado como SAP/Oracle (33 %), analítica (25 %) y cargas web/LAMP (17 %). Suele comercializarse como *appliance* integrado, arquitectura de referencia o modelo solo-software, incorporando funciones como deduplicación, compresión, *snapshots*, optimización WAN y *backup*/DR.

### 3.2 Infraestructura física de partida

#### Nivel de usuario
- Equipos cliente con **Windows 10** integrados en **Active Directory** y gestionados mediante políticas de seguridad y antivirus.
- Unidades de red corporativas con copia de seguridad diaria: `P:\` (personal) y `X:\` (departamental).
- Correo electrónico vinculado a Active Directory (Outlook, POP3 y OWA) y suite ofimática OpenOffice/LibreOffice.

#### Nivel de servidores (sistemas operativos y cargas)
- **Windows Server 2012/2016**: Active Directory y DNS, gestión de copias con IBM TSM, clúster de datos, servidores de impresión y Exchange Server.
- **IBM**:
  - **IBM AS400**: en proceso de retirada por migración de la aplicación de recaudación a Java/Oracle.
  - **IBM S/390**: nóminas de Diputación y sus organismos, y control horario.
- **Linux**:
  - **SUSE Linux Enterprise Server** (v10–v12, más de 100 servidores): aplicaciones web, contenedores servlet, PHP y bases de datos MySQL/PostgreSQL.
  - **CentOS**: contenedores servlet Java.
  - **Ubuntu Server**: GIS con PostgreSQL/PostGIS.
  - **Debian**: monitorización y alarmas (Zabbix).
- **Solaris**: servidores **Oracle T5-2** con Solaris 11.2 particionados en LDOMs para las bases de datos corporativas en alta disponibilidad con **Oracle RAC** (versiones Enterprise y Standard).

#### Plataforma de virtualización actual
Basada en **VMware vSphere 5.1** (versión obsoleta), con 1 *Data Center* virtual, 3 clústeres y 1 servidor independiente:

| Entorno | Hardware | Especificaciones por nodo | Licencia VMware | VMs alojadas | Estado |
|---|---|---|---|---|---|
| **Clúster Desarrollo** | 3 × IBM Blade HS21 | 2 × Intel Xeon E5504 @ 2 GHz (quad-core), 16 GB RAM, 1 × 60 GB HDD | Standard | > 40 VMs | Saturado (CPU: 2 *warning*, 1 crítico; RAM: 2 >90 %, 1 *warning*) |
| **Clúster Producción 1** | 6 × IBM BladeCenter HS22 | 2 × Intel Xeon E5540 @ 2,53 GHz (quad-core), 24 GB RAM, 2 × 60 GB HDD | Enterprise Plus (HA, DRS, vMotion) | > 50 VMs | Saturado (todos los nodos en aviso o crítico en CPU y RAM) |
| **Clúster Producción 2** | 2 × IBM System x3850 M2 (enracados) | 4 × Intel Xeon X7460 @ 2,66 GHz (6-core), 256 GB RAM, 2 × 60 GB HDD | Enterprise Plus | 60 VMs | Saturado en CPU y RAM |
| **Desborde Producción** | 1 × HP ProLiant DL360 | Servidor aislado (sin clúster) | — | ~20 VMs | Sin alta disponibilidad |

#### Almacenamiento corporativo
- Cabina **IBM Storwize V7000 Gen 2 Unified**:
  - Doble controladora activo/activo con 32 GB de caché por controladora (64 GB totales), doble fuente y ventilación redundante.
  - Conectividad por módulo de control: 8 puertos FC a 8 Gbps (4 por controladora) y 4 puertos host iSCSI a 1/10 Gbps. Dos nodos NAS con 4 puertos de 1 Gbps y 2 de 10 Gbps.
  - Funciones: IBM Systems Director, migración dinámica, clústeres hasta 960 unidades (1,92 PB), *Thin Provisioning*, almacenamiento unificado (bloques y archivos), FlashCopy, SSD/tiering, Metro Mirror/Global Mirror y *Real-time Compression* (hasta 5×).
  - Configuración física: cajón base + 5 expansiones y 2 nodos NAS:
    - Cajón base: 21 discos SAS 900 GB (10K rpm).
    - Expansión 1: 20 discos SAS 900 GB (10K rpm).
    - Expansiones 2, 3 y 4: 10 discos de 3 TB (7,2K rpm) cada una.
    - Expansión 5: 9 discos de 3 TB (7,2K rpm).
    - *Total inventariado*: 41 discos SAS de 900 GB (~36,9 TB brutos) y 39 discos de 3 TB (~117 TB brutos).
- Red SAN: **2 switches de fibra IBM SAN48B-5** a **8 Gbps** con zonificación y multicamino redundante.

#### Red y comunicaciones
- **Anillo metropolitano Gigabit** de fibra óptica que interconecta las sedes (Palacio Provincial, EPICSA, Edificio Europa, Edificio Glorieta, Avda. de Guadalquivir, Plaza Capuchinos, Edificio Roma, Campo del Sur/Valenzuela, IEDT, Cultura San Antonio, Residencia de Mayores, Cultura Rivadavia) mediante clústeres de conmutadores **HP 5500HI Series (JG311A)** con enlaces SFP monomodo LX y SFP+ de 10 Gbps.
- **Presencia web (WAN)** protegida por **2 cortafuegos/firewalls** de distintos fabricantes conforme al Esquema Nacional de Seguridad (ENS).
- **Red Privada Virtual (VPN)** en estrella con **10 Mbps simétricos agregados** (DSL/Fibra, MacroLAN y VPN IP) para conectar los ayuntamientos remotos.

### 3.3 Servicios ofrecidos en la Cloud Provincial (CADI)
- **PaaS**: Acceso centralizado a la base de datos corporativa **Oracle** para el **Ayuntamiento de Ubrique** (< 20.000 habitantes, con departamento TI propio), permitiéndole ahorrar licencias y soporte manteniendo sus servidores de aplicaciones (Contabilidad y Contratación) en local.
- **SaaS** *(modalidad mayoritaria)*: Plataforma de Administración Electrónica **MOAD-H** (Sede Electrónica, firma de servidor, asistente de tramitación, catálogo de procedimientos en versión modelada y simplificada) integrada con **G-Registro + SIR**, **Portafirm@s**, **e-Padrón**, **Decret@** y **Gede**. Desplegada en 12 ayuntamientos: *Alcalá del Valle, Algar, Algodonales, Barbate, Benalup-Casas Viejas, Bornos, El Bosque, Espera, Grazalema, Setenil de las Bodegas, Torre-Alháquime y Jimena de la Frontera*.
- **IaaS**: Virtualización de servidores ofrecida únicamente al **Ayuntamiento de Ubrique**, todavía sin mecanismos de autoaprovisionamiento. Uno de los objetivos futuros con HCI es habilitar dicho autoaprovisionamiento para ayuntamientos con personal TI.

### 3.4 Problemas detectados en la infraestructura actual
1. **Rendimiento en la E/S de datos**: obsolescencia de servidores y cabina, cuello de botella en enlaces FC de 8 Gbps y **latencias de disco inaceptables** con picos cercanos o superiores a **200 ms** en horario de producción.
2. **Falta de alta disponibilidad efectiva**: aunque existe clúster, multicamino y HA/vMotion, la saturación de memoria y CPU impide absorber las VMs de un nodo caído. Además, el servidor HP ProLiant DL360 de producción carece por completo de HA.
3. **Limitaciones de red virtual**: ausencia de interfaces físicas dedicadas por servidor para todas las VLANs (Servidores, Usuarios, DMZ, Desarrollo), impidiendo ubicar VMs de determinadas VLANs (p. ej., DMZ) en cualquier clúster. No es un problema de saturación de ancho de banda de red, sino de rigidez topológica.
4. **Costes crecientes de mantenimiento**: servidores y cabina IBM fuera de garantía/próximos a fin de soporte y renovación de licencias VMware con incrementos anuales. Renovar hardware con soporte a 5 años resulta más rentable que mantener equipos antiguos.
5. **Soporte descentralizado y compatibilidad**: convivencia de múltiples fabricantes (IBM, VMware, HP), lo que dificulta delimitar responsabilidades ante incidencias graves y complica la matriz de compatibilidad entre hardware, drivers y firmware.

---

## 4. Diseño y evolución hacia hiperconvergencia (HCI)

La propuesta de evolución sustituye la infraestructura de tres capas (servidores obsoletos + switches FC + cabina IBM V7000) por un **clúster hiperconvergente Dell EMC VxRail** con **VMware vSAN**, formando un *Software Defined Data Center* (SDDC) bajo un único fabricante (**Dell – EMC – VMware**).

### Arquitectura de almacenamiento distribuido con vSAN
- **Integración en el kernel de ESXi**: vSAN no requiere software ni *appliances* externos adicionales; agrega los discos locales de todos los nodos en un único **`vsanDatastore`**.
- **Topología**: soporta configuración **híbrida** (mínimo 1 SSD como caché + 1 HDD para capacidad por host) o **All-Flash** (mínimo 1 SSD por host).
- **Almacenamiento basado en objetos**: en lugar de bloques sobre RAID tradicional, vSAN almacena objetos con datos, metadatos e identificador único, configurables mediante políticas por VM:
  - *VM Home* (archivos de configuración y metadatos),
  - *VMDK* (disco virtual),
  - *Swap de VM*,
  - *Deltas de Snapshot*,
  - *Memoria de la VM*.
- **Tres mecanismos clave de interacción con disco**:
  1. **Caché SSD**: reserva configurable por máquina virtual para acelerar cargas críticas y elevar las IOPS.
  2. ***Striping***: división de objetos en fragmentos distribuidos entre los *disk groups* de distintos nodos para aumentar el ancho de banda de lectura/escritura.
  3. **Tolerancia a fallos distribuida (RAID distribuido)**: replicación de bloques entre nodos para sobrevivir a la caída de uno o incluso dos nodos/fallos completos.

### Gestión centralizada y ciclo de vida automatizado (VxRail)
- **Consola única en vCenter**: centraliza las operaciones de virtualización tradicionales, la configuración de vSAN y la gestión hardware de cada nodo (discos, tarjetas de red, fuentes de alimentación).
- **Soporte bidireccional integrado**: comunicación directa desde vCenter con el soporte de Dell EMC para apertura y seguimiento automático de alarmas e incidencias.
- **Automated Life Cycle Management (LCM)**: actualización unificada y validada mediante un paquete único (`.zip`) que incluye BIOS, firmware de NICs y discos, drivers y software vSphere/vCenter, eliminando los conflictos de compatibilidad entre capas.

---

## 5. Comparativas y soluciones técnicas evaluadas

El estudio tomó como referencia el **Cuadrante Mágico de Gartner para Infraestructuras Hiperconvergentes (noviembre de 2019)**, evaluando a los tres líderes del mercado: **VMware vSAN**, **Nutanix** y **HPE SimpliVity**.

| Criterio | VMware vSAN (con Dell EMC VxRail) | Nutanix | HPE SimpliVity |
|---|---|---|---|
| **Arquitectura / SDS** | Integrado directamente en el kernel de ESXi/vSphere; crea un único `vsanDatastore` basado en objetos | **NDFS** (*Nutanix Distributed File System*) con **Controller VM (CVM)** en cada nodo; arquitectura *shared-nothing* sin backplane/RAID | **HPE OmniStack** sobre servidores **HPE ProLiant** con **tarjeta aceleradora hardware OmniStack** |
| **Problema 1: Rendimiento E/S** | Datastore distribuido único, caché SSD/NVMe/Optane y *striping*; alto incremento de IOPS al sumar nodos | Acceso local directo a discos mediante CVM (buffer de controladora) y eliminación del cuello de botella SAN | Deduplicación y compresión *in-line* (+1.000 % de aprovechamiento de espacio); la tarjeta OmniStack descarga la CPU |
| **Problema 2: Alta disponibilidad** | Tolerancia a fallos distribuida (RAID distribuido) a nivel de nodo/clúster mediante políticas | Replicación de VMs en el clúster (factor ×2 o ×3 según criticidad) | Clúster de recursos compartidos con alta disponibilidad, movilidad y backup integrado (recupera >1 TB en <60 s) |
| **Problema 3: Red virtual y latencia** | Integrado con vSphere (v6.5+ permite puertas de enlace distintas por servicio VMkernel sin rutas estáticas); redes 1/10/25/40/100 GbE | Replicación entre nodos por Ethernet de ultra baja latencia (nanosegundos) | Delega la virtualización de red en el hipervisor (VMware vSphere o Microsoft Hyper-V) |
| **Problema 5: Soporte centralizado** | **Completo** con **Dell EMC VxRail** (hardware + vSphere + vSAN bajo un único fabricante) | **Completo** con hipervisor propio **Acropolis (AHV)**; requiere soporte de terceros si se usa vSphere | **Parcial**: cubre hardware y OmniStack, pero el hipervisor (VMware/Microsoft) depende de terceros |
| **Curva de aprendizaje** | **Mínima**: mismo equipo técnico ya domina vSphere, vCenter y vConverter | **Alta** si se adopta Acropolis para mantener soporte único | **Baja** si se mantiene vSphere/vCenter como consola |
| **Escalabilidad y flexibilidad** | Agnóstico en hardware (>15 fabricantes, ~2.400 discos certificados); escalado independiente de CPU, RAM, caché y disco | Escalado modular por bloques/nodos; compatible con vSphere, Hyper-V y KVM | Modelos hasta 44 cores, >1.400 GB RAM y 24 TB; multi-hipervisor e integración con cabinas existentes |

### Decisión final
Se descartó HPE SimpliVity por no resolver completamente el soporte único del hipervisor. Entre los dos únicos fabricantes con *stack* completo (VMware y Nutanix), ambos resuelven los problemas técnicos y presentan ROI similares, por lo que **la curva de aprendizaje y la continuidad operativa con VMware** inclinaron la balanza a favor de **VMware vSAN sobre Dell EMC VxRail**:
- Reduce el tiempo de implantación y el coste de formación del equipo.
- Permite migrar desde vSphere 5.1 sin cambiar de hipervisor ni incurrir en costes extra de reconversión.
- Unifica soporte de hardware y software en un solo punto de contacto (Dell EMC).

---

## 6. Implementación y migración

Al partir de **vSphere 5.1** y necesitar una renovación integral del hardware, la estrategia se basa en **migración de cómputo y almacenamiento simultánea con vMotion** (*shared-nothing vMotion*), buscando **mínima o nula reconfiguración** y **migración en caliente sin pérdida de servicio**.

### Escenarios de migración VMware evaluados
| Escenario | Arquitectura | Mecanismo | Aplicación al caso |
|---|---|---|---|
| **Escenario A** | 1 único vCenter, 1 dominio SSO | Interfaz web de vSphere (sin almacenamiento compartido) | No elegido |
| **Escenario B** | 2 vCenters, 2 dominios SSO | API / PowerCLI | No elegido |
| **Escenario C** | **2 vCenters, 1 único dominio SSO (ELM - *Enhanced Linked Mode*)** | **Interfaz web de vSphere** (sin almacenamiento compartido entre clúster antiguo y nuevo) | **Elegido**, por permitir desplegar una infraestructura VxRail nueva con su propio vCenter dentro del mismo dominio SSO |

### Límites operativos de migraciones simultáneas (ESXi 5.0–6.5)
vCenter asigna costes de recursos y encola automáticamente las operaciones que exceden los límites de red, datastore o host:

| Recurso | Operación | Condición / versión ESXi | Límite máximo |
|---|---|---|---|
| **Red** | vMotion | 1 GbE (ESXi 5.0–6.5) | **4** vMotions concurrentes/host |
| **Red** | vMotion | 10 GbE (ESXi 5.0–6.5) | **8** vMotions concurrentes/host |
| **Datastore** | vMotion | ESXi 5.0–6.5 | **128** por datastore |
| **Datastore** | Storage vMotion | ESXi 5.0–6.5 | **8** por datastore |
| **Host** | vMotion | ESXi 5.0–6.5 | **8** por host |
| **Host** | Storage vMotion | ESXi 5.0–6.5 | **2** por host |
| **Host** | *Shared-Nothing* vMotion | ESXi 5.1–6.5 | **2** por host |
| **Host** | Otras operaciones de aprovisionamiento (clonación, despliegue, migración en frío) | ESXi 5.0–6.5 | **8** por host |

> **Nota técnica:** Cuando se realiza vMotion entre una red origen de 1 GbE y una red destino vSAN de 10 GbE, el tráfico queda limitado al enlace más lento (1 GbE).

---

## 7. Resultados, métricas y costes

### Comparativa de rendimiento (datos de la memoria)
| Métrica | Infraestructura actual (IBM V7000 + FC 8 Gbps) | Referencia HCI (VMware vSAN) |
|---|---|---|
| **IOPS máximas** | **22.275 IOPS** (picos medidos en las interfaces hacia el clúster) | **915.000 IOPS** en lectura / **465.000 IOPS** en modo mixto lectura-escritura (clúster de 16 nodos) |
| **Latencia de acceso a disco** | Picos cercanos o superiores a **200 ms** en producción | Eliminación del salto SAN FC mediante almacenamiento local distribuido y caché SSD/NVMe |
| **Red de producción (teletrabajo COVID-19)** | Funcionamiento normal registrado en el periodo `28/03/2020 – 04/04/2020` | Escalable a redes Ethernet de 10/25/40/100 GbE |

*(Nota: el TFM no incluye benchmarks propios ejecutados sobre un clúster VxRail físico debido a las restricciones derivadas de la COVID-19; las cifras de vSAN provienen de referencias de rendimiento documentadas en la memoria).*

### Análisis de costes y ROI
- El documento **no detalla presupuestos cerrados ni un desglose económico de TCO** (en euros) para la adquisición de cada fabricante.
- El análisis económico es cualitativo y comparativo, apoyado en fuentes del sector (VMware) y en un TFG previo de referencia (Gonzalo Anuncibay Sánchez, sobre implantación de Nutanix en un CPD).
- Se identifican como factores determinantes de rentabilidad:
  - Sustituir el pago creciente de mantenimiento de equipos IBM/VMware fuera de garantía por hardware nuevo con soporte a **5 años**.
  - Evitar **costes de formación y migración compleja** al mantenerse en el ecosistema VMware (frente a un cambio de hipervisor como Nutanix Acropolis).
  - Reducción de espacio, consumo energético y complejidad de gestión en el CPD.

---

## 8. Conclusiones

1. La infraestructura de virtualización tradicional (tres capas con cabina externa y servidores obsoletos) ha quedado superada en rendimiento, disponibilidad y escalabilidad por la **hiperconvergencia**.
2. El **almacenamiento distribuido basado en software (SDS)** junto con discos SSD/flash ofrece un salto exponencial en IOPS y reducción de latencia frente a una red SAN de 8 Gbps saturada.
3. En una *cloud* provincial como **CADI**, cuya demanda de servicios crece de forma continua —y cuya importancia quedó reforzada durante la pandemia de COVID-19 con el auge del teletrabajo y la virtualización—, la HCI aporta **escalabilidad predecible, tolerancia a fallos real y base para ofrecer autoaprovisionamiento IaaS** a los ayuntamientos.
4. La solución **VMware vSAN sobre Dell EMC VxRail** es la opción más adecuada para la organización porque resuelve simultáneamente los cinco problemas detectados (E/S, HA, red, costes de mantenimiento y soporte fragmentado), automatiza las actualizaciones de firmware/software (*Automated LCM*) y minimiza la curva de aprendizaje al mantener vCenter/vSphere.
5. Aunque la situación sanitaria impidió realizar pruebas de concepto en hardware real del fabricante, el análisis documental y las demos interactivas respaldan abordar la planificación de la migración en los próximos meses.
