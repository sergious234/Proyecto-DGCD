# Resumen: Nota de Discusión Interna — Hiperconvergencia (HCI) en el CPD de la UHU

**Fuente:** *Nota de Discusión - Hiperconvergencia (HCI) en el CPD de la UHU.pdf* (3 páginas)  
**Asignatura:** Diseño y Gestión de Centros de Datos (Universidad de Huelva)  
**Tipo de documento:** Nota de discusión interna para trabajo en grupo

---

## 1. Contexto y objetivo del documento

### Contexto
- El proyecto de la asignatura consiste en diseñar el **Centro de Proceso de Datos (CPD) de la Universidad de Huelva (Campus El Carmen)**, tomando como base documentación real de licitación.
- En los proyectos de referencia recopilados por el grupo predomina el **modelo clásico/tradicional**, compuesto por servidores *blade/rack* y cabinas de almacenamiento **SAN** (con protocolos FC, iSCSI 10G o FCoE).
- No obstante, el enunciado del proyecto valora positivamente en el **Estado del Arte (Tarea 1)** y en la **Reflexión (Tarea 3)** un análisis práctico y crítico de soluciones actuales frente a los enfoques tradicionales.
- El documento propone apoyar esta evaluación en un **TFM de referencia sobre virtualización con HCI** para decidir de forma fundamentada si conviene adoptar la hiperconvergencia parcialmente o descartarla con argumentos sólidos ante el tribunal.

### Objetivo
Servir como punto de partida para decidir en grupo si la infraestructura de cómputo y almacenamiento del proyecto seguirá **únicamente el modelo clásico (SAN + servidores blade/rack)** o si conviene evaluar una **arquitectura híbrida (clúster HCI + NAS)**.

---

## 2. Argumentos y alternativas evaluadas sobre HCI en el CPD de la UHU

El documento explica que, frente al modelo clásico (que separa servidores de cómputo, red dedicada de almacenamiento FC/SAN y cabinas externas), la **hiperconvergencia (HCI)** unifica cálculo, almacenamiento definido por software (**SDS**) y virtualización en nodos estándar gestionados desde una única consola centralizada.

### Comparativa: Arquitectura tradicional (SAN) vs. Hiperconvergente (HCI)

| Criterio | Arquitectura tradicional (Blade/Rack + SAN) | Arquitectura hiperconvergente (HCI) |
| :--- | :--- | :--- |
| **Complejidad de capas** | **Alta:** servidores, switches de red, switches FC/SAN y cabinas independientes. | **Baja:** nodos unificados con gestión y actualizaciones centralizadas (p. ej., consola tipo vCenter en vSAN/VxRail). |
| **Rendimiento E/S y latencia** | Muy sólido en entornos FC dedicados, pero exige diseñar y mantener una red SAN aparte. | Muy alto en cargas virtualizadas y VDI gracias a discos locales distribuidos y cachés flash/NVMe. |
| **Escalado** | **Independiente:** permite ampliar solo cabinas de disco sin comprar más CPU/RAM. | **Acoplado:** añadir nodos suma CPU, RAM y disco a la vez (penaliza si solo se necesita almacenamiento). |
| **Soporte y operación** | Frecuentemente fragmentado entre distintos fabricantes (servidor, cabina, hipervisor). | Centralizado en un solo *stack* (especialmente en soluciones integradas tipo VMware vSAN/VxRail o Nutanix). |
| **Alineación con el pliego** | **Directa:** es el estándar mayoritario en los proyectos previos de la asignatura. | Requiere justificación explícita de costes, compatibilidad y política de licenciamiento. |

### Casos de uso adecuados e inadecuados para HCI en una universidad
- **Dónde SÍ aporta valor:**
  - Virtualización general de servicios departamentales y académicos.
  - Escritorios virtuales (**VDI**) y laboratorios docentes bajo demanda.
  - Bases de datos transaccionales y máquinas virtuales críticas que se beneficien de alta disponibilidad y gestión unificada.
- **Dónde NO es óptima:**
  - Almacenamiento masivo, *backups* o archivos históricos (*Big Data* / datos fríos), ya que el escalado acoplado obliga a pagar por CPU/RAM adicional solo para ganar capacidad de disco.
  - Entornos de licitación pública muy sensibles al *vendor lock-in* y a los costes recurrentes de licencias.

### Alternativas planteadas
1. **100 % SAN clásica (blade/rack + cabinas SAN):** opción alineada directamente con los proyectos previos de referencia.
2. **Solo comparativa en el Estado del Arte:** mantener el diseño clásico y analizar la HCI únicamente de forma teórica/crítica en la Tarea 1.
3. **Propuesta equilibrada — Arquitectura híbrida (HCI + NAS):** planteada como la alternativa más realista y defendible frente a un enfoque de «todo o nada». Consta de:
   - **Clúster HCI acotado (cómputo + almacenamiento crítico):** para virtualización general, servicios críticos, bases de datos y VDI, aprovechando la simplicidad operativa y la alta disponibilidad.
   - **NAS externo sobre red Ethernet 10G:** para *backups*, repositorios de imágenes/ISOs, archivos departamentales y datos fríos, priorizando el coste por TB frente a la latencia mínima.
   - **Política clara de respaldo (RPO/RTO):** separar la producción (HCI) del repositorio secundario (NAS) permite cubrir un vacío habitual en los proyectos de referencia y documentar un plan de recuperación realista.

---

## 3. Métricas, costes y requisitos

### Requisitos técnicos de referencia (pliego del CPD)
- **Ubicación:** Universidad de Huelva — Campus El Carmen.
- **Capacidad física:** **20 racks de 42U**.
- **Conectividad:** enlaces de **1 Gbps en acceso** y **10 Gbps en troncal**.
- **Disponibilidad e integración:** requisitos de **alta disponibilidad** y **compatibilidad con la red del campus**.
- **Topología en caso de HCI híbrida:** el NAS externo operaría sobre **red Ethernet 10G**; para el clúster HCI se plantea valorar cómo reflejarlo en la topología (10G / VLAN dedicada).
- **Respaldo y recuperación:** necesidad de definir una política explícita de copias y objetivos **RPO/RTO**.

### Presupuesto y perspectiva económica (CAPEX vs. TCO)
- **Presupuesto de licitación de referencia:** en torno a **600.000 €** (licitación base del pliego del CPD).
- **Corto plazo (CAPEX de licitación):** una solución HCI *all-flash* con licencias empresariales no siempre resulta más barata de entrada que una configuración clásica equilibrada.
- **Medio plazo (TCO a 5 años):** según el TFM de referencia, la HCI puede resultar muy rentable cuando:
  - Sustituye hardware envejecido con costes de mantenimiento elevados.
  - Reduce espacio físico y cableado SAN.
  - Aprovecha el conocimiento previo del equipo técnico en el hipervisor, evitando altos costes de migración o formación.
- **Criterio económico recomendado:** no presentar la HCI como «más barata por defecto», sino como una opción competitiva en coste total de propiedad (TCO) y simplicidad de gestión cuando el perfil de carga es predominantemente virtualización densa.

---

## 4. Riesgos y debates abiertos

### Principales riesgos identificados
- **Ineficiencia económica por escalado acoplado:** adquirir nodos HCI completos (CPU + RAM + disco) únicamente para ampliar capacidad de almacenamiento masivo, *backups* o datos fríos encarece la solución sin aportar valor.
- ***Vendor lock-in* y licenciamiento:** en una licitación pública universitaria, donde pesan el precio y la interoperabilidad, depender de un ecosistema cerrado o de suscripciones anuales elevadas es un punto débil fácil de cuestionar en la defensa ante el tribunal.
- **Desalineación con el estándar habitual de la asignatura:** optar por HCI exige un esfuerzo extra de justificación técnica, económica, de compatibilidad y de licenciamiento frente al modelo SAN tradicional.
- **CAPEX inicial:** riesgo de encarecer la inversión inicial si se opta por configuraciones *all-flash* con licencias empresariales.

### Debates abiertos (4 decisiones pendientes para la reunión del grupo)
1. **Enfoque arquitectónico:** ¿mantener 100 % SAN clásica, adoptar HCI parcial (híbrida con NAS) o dejar la HCI solo como comparativa en el Estado del Arte?
2. **Fabricante y diseño de red (si se elige HCI parcial):** ¿qué fabricante/enfoque es más defendible (**VMware vSAN/VxRail**, **Nutanix** o **HPE SimpliVity**) y cómo se refleja en la topología de red (10G / VLAN dedicada)?
3. **Impacto presupuestario:** ¿cómo encaja la decisión elegida en el presupuesto de referencia (~600.000 € de licitación base)?
4. **Reparto de responsabilidades:** ¿quién asume el bloque de almacenamiento/procesamiento para garantizar coherencia entre diagramas de bloques, emuladores y tablas de costes?

---

## 5. Conclusiones

- La decisión sobre HCI no debe plantearse en términos absolutos («todo o nada»), ni venderse como la opción más económica de entrada.
- Si se busca incorporar HCI al diseño del CPD de la UHU, la **arquitectura híbrida (clúster HCI acotado + NAS sobre Ethernet 10G)** es la alternativa más equilibrada y defendible: combina simplicidad operativa y alto rendimiento en virtualización crítica/VDI con bajo coste por TB para *backups* y datos fríos, además de facilitar la definición de una política **RPO/RTO** realista.
- En cualquier caso, es necesario **cerrar cuanto antes las 4 preguntas de la reunión de grupo** para no bloquear el diseño de red ni el presupuesto (~600.000 €).
- Como paso previo clave, se recomienda **revisar el TFM de hiperconvergencia** (especialmente sus apartados de comparativa entre fabricantes, costes y conclusiones) para disponer de base técnica rigurosa tanto para justificar la opción híbrida como para descartarla en favor del modelo SAN tradicional.
