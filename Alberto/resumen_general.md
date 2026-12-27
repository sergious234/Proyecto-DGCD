# Resumen General: Arquitectura, Hiperconvergencia y Sostenibilidad Térmica para el Proyecto de CPD

Este documento integra las conclusiones principales de los tres ficheros de referencia analizados para el diseño del **Centro de Proceso de Datos (CPD) de la Universidad de Huelva (Campus El Carmen)** (asignatura *Diseño y Gestión de Centros de Datos*):

1. **TFM de referencia (`TFM de Hiperconvergencia.pdf`)**: caso real de evolución de una *cloud* pública provincial (**CADI**, Cádiz) desde virtualización tradicional hacia hiperconvergencia (HCI).
2. **Nota de discusión interna (`Nota de Discusión - Hiperconvergencia (HCI) en el CPD de la UHU.pdf`)**: análisis de aplicabilidad de HCI frente al modelo SAN clásico para el CPD de la UHU (~600.000 € de licitación base, 20 racks de 42U, 1 Gbps acceso / 10 Gbps troncal).
3. **Anexo técnico-económico (`anexo_recuperacion_termica_cpd.pdf`)**: estudio de viabilidad de recuperación de calor residual del CPD para la residencia universitaria colindante (~10 m) y su piscina exterior.

---

## 1. Eje de Cómputo y Almacenamiento: Del modelo SAN clásico a la Hiperconvergencia (HCI)

### Lecciones del TFM de referencia (Caso CADI)
- **Situación de partida:** infraestructura clásica de 3 capas (servidores IBM Blade/System x con vSphere 5.1 saturados, 2 switches FC a 8 Gbps y cabina IBM Storwize V7000 Gen 2) con cinco problemas críticos: cuellos de botella en E/S (picos de **22.275 IOPS** y latencias **~200 ms**), alta disponibilidad degradada por falta de recursos, rigidez de red virtual/VLANs, costes crecientes de mantenimiento fuera de garantía y soporte fragmentado entre fabricantes.
- **Solución elegida:** tras comparar **VMware vSAN (Dell EMC VxRail)**, **Nutanix** y **HPE SimpliVity**, se selecciona **VMware vSAN sobre Dell EMC VxRail** por unificar soporte hardware/software en un solo fabricante, automatizar actualizaciones (*Automated LCM*), ofrecer almacenamiento distribuido por objetos (`vsanDatastore`, caché SSD, *striping*, tolerancia a fallos distribuida) y minimizar la curva de aprendizaje al mantener vCenter/vSphere.
- **Migración:** estrategia *shared-nothing* vMotion en caliente mediante **Escenario C** (2 vCenters en 1 único dominio SSO con *Enhanced Linked Mode*), respetando límites de concurrencia en ESXi (p. ej., 2 *shared-nothing* vMotion simultáneos por host; 4 u 8 vMotions por red de 1 GbE o 10 GbE respectivamente).
- **Impacto esperado:** salto teórico de IOPS (referencias vSAN de hasta 915.000 IOPS lectura / 465.000 mixtas en 16 nodos) y reducción de TCO a 5 años al sustituir hardware obsoleto, aunque **sin benchmarks propios ni desglose de presupuesto en euros** debido a las restricciones de la COVID-19.

### Aplicabilidad al CPD de la UHU (Nota de Discusión)
- **Contexto del pliego UHU:** 20 racks de 42U, red de 1 Gbps en acceso y 10 Gbps en troncal, presupuesto de licitación base de **~600.000 €** y predominio de proyectos previos basados en modelo clásico (blade/rack + SAN FC/iSCSI).
- **Fortalezas de HCI en la UHU:** ideal para virtualización general, VDI, laboratorios docentes bajo demanda y bases de datos transaccionales por su simplicidad operativa y alta disponibilidad.
- **Limitaciones y riesgos:**
  - **Escalado acoplado:** penaliza el coste si se amplía solo para almacenamiento masivo, *backups* o datos fríos (obliga a comprar CPU/RAM innecesaria).
  - **CAPEX y *vendor lock-in*:** una HCI *all-flash* con licencias empresariales puede no ser más barata de entrada y genera dependencia de un ecosistema cerrado en licitación pública.
- **Propuesta recomendada — Arquitectura Híbrida (HCI + NAS):**
  - **Clúster HCI acotado** para cargas de cómputo y almacenamiento crítico (virtualización, BBDD, VDI).
  - **NAS externo sobre Ethernet 10G** para *backups*, repositorios de ISOs/imágenes y datos fríos (priorizando €/TB).
  - Permite definir una política explícita de respaldo y objetivos **RPO/RTO**, cubriendo un vacío habitual en otros proyectos.
- **Decisiones pendientes en grupo:** elegir entre 100 % SAN clásica, HCI híbrida con NAS o HCI solo como comparativa teórica; definir fabricante (VxRail/vSAN, Nutanix o SimpliVity) y topología 10G/VLAN; encajarlo en los ~600.000 €; y asignar responsables.

---

## 2. Eje de Eficiencia Energética y Sostenibilidad: Recuperación Térmica del CPD

### Propuesta evaluada (Anexo de Recuperación Térmica)
- **Concepto:** subsistema secundario y desacoplado (sin agua dentro de los racks) que capta calor en las unidades superiores de climatización mediante agua de red y lo almacena en un **tanque vertical cilíndrico calorifugado exterior** (`D = 5 m`, `H = 10 m`, `~196 m³` brutos / `~180 m³` útiles, `~196 t` lleno) para abastecer a la residencia universitaria (~10 m, 310 habitaciones / ~430 plazas) en precalentamiento de ACS (`12,9–21,5 m³/día`) y lavandería (`3–6 m³/día`), además de reposición puntual de la piscina (`150 m³`, `0,6–1,1 m³/día` en verano).
- **Operación por nivel:** llenado por ciclos de 2–3 días solo cuando el tanque alcanza nivel muy bajo; el resto del tiempo el CPD opera con su climatización estándar redundante. Se descarta la operación sin tanque por falta de simultaneidad entre generación continua y demanda irregular.

### Viabilidad técnico-económica y decisión
- **CAPEX adicional estimado:** **~95.000 – 190.000 €** (depósito, cimentación armada para ~200 t, intercambiador, bombas, válvulas y tubería), sin incluir sistemas anti-Legionella ni OPEX.
- **Ahorro anual bruto:** **~9.900 – 16.400 €/año** (~8.000–13.500 €/año térmicos en residencia + ~1.900–2.900 €/año eléctricos en enfriadoras del CPD con EER = 2,62).
- **Payback:** **~6 a 19 años** (~11 años en escenario medio, mayor en términos netos).
- **Riesgo sanitario crítico:** agua templada (35–50 °C) en rango óptimo de proliferación de ***Legionella pneumophila*** (RD 487/2022), exigiendo apoyo térmico ≥ 60 °C, biocidas/choques térmicos a 70 °C y analíticas periódicas.
- **Conclusión:** **se descarta del presupuesto base** por alto CAPEX, estacionalidad (verano con residencia casi vacía, sin suelo radiante), complejidad sanitaria y largo retorno. Se documenta como anexo por rigor metodológico (ODS 7, 9, 11, 12 y 13) y se priorizan medidas internas más rentables en el CPD: **confinamiento de pasillo frío**, **variadores EC** y ***free cooling***.

---

## 3. Síntesis Global para el Trabajo de CPD

| Dimensión | Enfoque recomendado / Conclusión |
| :--- | :--- |
| **Infraestructura TI** | Evaluar **arquitectura híbrida (HCI acotado + NAS 10G)** frente a SAN clásica, evitando el enfoque «todo o nada» y justificando TCO a 5 años, *vendor lock-in* y política RPO/RTO dentro de los **~600.000 €**. |
| **Referencia técnica HCI** | **VMware vSAN / Dell EMC VxRail** es el referente mejor documentado por soporte único, *Automated LCM* y continuidad operativa, aunque el TFM carece de cifras de presupuesto cerrado y benchmarks propios. |
| **Climatización y Sostenibilidad** | Mantener climatización redundante estándar con **confinamiento de pasillo frío, variadores EC y *free cooling***; dejar la **recuperación térmica externa como anexo descartado** con justificación cuantitativa. |
