# Resumen: Anexo X — Estudio de viabilidad técnico-económica de recuperación térmica secundaria del CPD

**Documento fuente:** [anexo_recuperacion_termica_cpd.pdf](file:///home/sergio/Projects/master/DGCD/tareas/proyecto/Alberto/anexo_recuperacion_termica_cpd.pdf) (5 páginas; la página 5 contiene únicamente cabecera y pie de página, sin cuerpo de texto).  
**Ámbito:** Campus El Carmen — Universidad de Huelva (Asignatura: *Diseño y Gestión de Centros de Datos*).

---

## 1. Contexto y objetivo del documento

El anexo documenta un estudio de viabilidad técnico-económica orientado a explorar soluciones innovadoras y sostenibles para la refrigeración del Centro de Proceso de Datos (CPD) de la Universidad de Huelva, más allá de la climatización convencional redundante (enfriadoras aire-agua y unidades de precisión con circuito hidráulico duplicado).

El objetivo principal es evaluar la integración energética del CPD con su entorno inmediato en el Campus El Carmen —la **residencia universitaria colindante** (a unos **10 m**) y su **piscina exterior**— bajo una doble premisa:

1. **No desperdiciar agua**, reutilizando el caudal de paso para usos reales existentes.
2. **Aprovechar el calor residual** generado por el equipamiento de Tecnologías de la Información (TI).

El planteamiento se alinea con la **Agenda 2030** (ODS) y directivas europeas de eficiencia energética (Pacto Verde Europeo):
- **ODS 7 (Energía asequible y no contaminante, meta 7.3):** mejorar la eficiencia energética global del campus reduciendo la demanda térmica de apoyo en el edificio vecino.
- **ODS 9 (Industria, innovación e infraestructura, meta 9.4):** explorar el acoplamiento energético entre una infraestructura crítica universitaria y los edificios del entorno.
- **ODS 11 (Ciudades y comunidades sostenibles) y ODS 12 (Producción y consumo responsables, meta 12.2):** economía circular local reutilizando agua de paso.
- **ODS 13 (Acción por el clima):** mitigación indirecta de emisiones al reducir consumo de electricidad/gas en la residencia y esfuerzo de refrigeración en el CPD.

**Motivo de inclusión como anexo pese a su descarte:** aporta (1) rigor metodológico justificando con datos el descarte, (2) trazabilidad y alineación con el pliego sin contaminar el diseño principal ni comprometer la disponibilidad, y (3) valor de referencia futura ante cambios energéticos o remodelaciones del campus.

---

## 2. Arquitectura o propuesta técnica

El sistema se concibe como un **subsistema secundario y desacoplado** que nunca sustituye ni compromete la climatización principal redundante del CPD. Se evita introducir tuberías de agua en los armarios rack para mantener sencillo el mantenimiento interior.

### 2.1. Circuito de agua de paso y tanque calorifugado
- **Intercambio térmico superior:** el agua potable de red («del grifo») circula por el intercambiador instalado en las unidades de aire acondicionado/disipación situadas en la parte alta del CPD, absorbe parte del calor rechazado y se descarga en un **tanque vertical cilíndrico calorifugado** exterior.
- **Justificación del calorifugado:** permite conservar el calor extraído durante los días de vaciado y aprovecharlo como agua precalentada en la residencia.

### 2.2. Lógica de operación por nivel
- **Consumo continuo activo:** el tanque actúa como pulmón térmico abasteciendo de forma continua a la residencia (precalentamiento de ACS y lavandería), riego del césped o llenado/reposición puntual de la piscina.
- **Llenado por ciclos controlado por altura:** la refrigeración con agua de red solo se activa cuando el tanque alcanza un nivel muy bajo, operando de forma continua durante **2 o 3 días seguidos** hasta llegar a su altura máxima; entonces se corta el paso de agua de red y el CPD opera solo con su climatización estándar.

### 2.3. Comparativa arquitectónica: con tanque vs. sin tanque
| Criterio | Con tanque de pulmón (5 m × 10 m) | Sin tanque (paso directo) |
| :--- | :--- | :--- |
| **Sincronización generación/consumo** | Desacopla el calor continuo del CPD de la demanda irregular (ciclos de 2–3 días) | Exige simultaneidad; sin demanda no hay aprovechamiento |
| **CAPEX inicial** | Elevado (~95.000 – 190.000 € orientativos) | Menor (sin depósito exterior ni losa armada) |
| **Aprovechamiento térmico y control** | Conserva el calor gracias al calorifugado; control sencillo por nivel | Regulación instantánea más compleja; poca capacidad ante picos |
| **Riesgo de desperdicio y bypass** | Minimiza el desperdicio (llenado solo a nivel muy bajo) | Alto riesgo de bypass constante o excedentes de agua templada |
| **Complejidad sanitaria (Legionella)** | Exige control estricto (RD 487/2022), desinfección y apoyo a ≥ 60 °C en ACS | Reduce volumen estancado, pero no elimina el riesgo ni las exigencias sanitarias en ACS |

La opción sin tanque solo sería viable con un consumidor térmico continuo a escasa distancia, condición que no se cumple en la residencia universitaria (picos horarios y fuerte estacionalidad estival) ni en la piscina o el riego.

---

## 3. Datos cuantitativos, métricas y costes

### 3.1. Dimensionamiento del tanque y caracterización de sumideros
- **Residencia universitaria:** 310 habitaciones (60 individuales adaptadas, 120 dobles y 130 individuales estándar), hasta **~430 plazas**. Al tener climatización individual frío/calor en techo y carecer de suelo radiante, el aprovechamiento se limita a **precalentamiento de ACS** y aporte puntual a **lavandería**.
- **Piscina exterior:** vaso de referencia de **5 m × 15 m × 2 m** (**150 m³ útiles**). Llenado puntual; reposición por evaporación reducida en verano.
- **Tanque vertical cilíndrico exterior:** diámetro `D = 5 m` (`r = 2,5 m`), altura `H = 10 m`.
  - Volumen geométrico bruto: `V = π · (2,5)² · 10 ≈ 196,35 m³` (~196.350 litros).
  - Volumen útil (descontando cámara de aire y margen operativo): **175–185 m³** (~180 m³ de referencia).
  - Peso lleno: **~196 toneladas** sobre la base (requiere losa de cimentación armada dedicada, estudio geotécnico y drenajes).

**Demanda diaria estimada (curso académico, ocupación alta):**
| Uso diario | Referencia | Caudal aprox. (m³/día) |
| :--- | :--- | :--- |
| ACS (duchas y lavabos) | 30–50 L/persona·día (~430 plazas) | 12,9 – 21,5 |
| Lavandería (máquinas industriales) | Uso variable según rotación | 3,0 – 6,0 |
| Reposición piscina exterior (verano) | Evaporación media en Huelva | 0,6 – 1,1 |

- **Autonomía del tanque (~180 m³ útiles):**
  - **6,5 a 11 días** considerando la demanda conjunta de ACS y lavandería (**~16–27 m³/día**).
  - **3 a 4 días** si cubriera el consumo potable total de la residencia (**~46–62 m³/día**).

### 3.2. Inversión adicional estimada (CAPEX orientativo)
| Partida | Coste estimado |
| :--- | :--- |
| Depósito vertical cilíndrico calorifugado (~200 m³; acero inox. 304/316L o carbono con revestimiento sanitario, aislamiento y chapa protectora) | ~60.000 – 120.000 € |
| Obra civil y cimentación (losa armada para ~200 t, drenajes y vallado) | ~15.000 – 30.000 € |
| Intercambiador, bombas, válvulas motorizadas (bypass), tubería aislada (~10 m) e instrumentación | ~20.000 – 40.000 € |
| **Total CAPEX adicional orientativo** | **~95.000 – 190.000 €** |

*(No incluye equipos de desinfección anti-Legionella ni OPEX anual de mantenimiento o analíticas.)*

### 3.3. Ahorro energético estimado y amortización (Payback)
- **Ahorro térmico en la residencia (ACS + lavandería):** precalentar ~16–27 m³/día con un salto útil de **~20 °C** durante **~240 días** de curso académico aporta **~89.000 – 150.000 kWh térmicos/año**. A ~0,09 €/kWh, equivale a **~8.000 – 13.500 €/año** (más si sustituye energía eléctrica directa).
- **Ahorro eléctrico en refrigeración del CPD:** operando por ciclos de llenado (~**70 días equivalentes/año**) con una descarga útil de **20–30 kW térmicos** sobre enfriadoras de referencia (**EER = 2,62**):
  - `Ahorro eléctrico CPD ≈ [(20 a 30 kW) × (70 × 24 h)] / 2,62 ≈ 12.800 – 19.200 kWh/año`.
  - A ~0,15 €/kWh, equivale a **~1.900 – 2.900 €/año**.
- **Ahorro anual conjunto bruto estimado:** **~9.900 – 16.400 €/año** (antes de descontar bombeo adicional, mantenimiento y control sanitario frente a Legionella).
- **Plazo de amortización (Payback):**
  - `Payback = CAPEX (95.000 – 190.000 €) / Ahorro anual (9.900 – 16.400 €) ≈ 6 a 19 años`.
  - En un escenario medio, **~11 años**, alargándose al descontar el OPEX de mantenimiento y analíticas (salvo una subida fuerte y sostenida de electricidad o gas).

---

## 4. Beneficios y riesgos / limitaciones

### Beneficios
- Aprovechamiento de calor residual y alineación conceptual con la **economía circular**, el Pacto Verde Europeo y los **ODS 7, 9, 11, 12 y 13**.
- Reducción de demanda térmica de apoyo en la residencia y pequeño alivio eléctrico en las enfriadoras del CPD.
- Sin impacto sobre la disponibilidad ni la simplicidad de mantenimiento interior (subsistema secundario desacoplado, sin tuberías de agua en los racks).
- Valor documental del anexo: rigor metodológico, trazabilidad frente al pliego y referencia ante futuros escenarios energéticos.

### Riesgos y limitaciones
- **Riesgo sanitario frente a *Legionella pneumophila* (RD 487/2022):** un tanque calorifugado con agua templada (**35–50 °C**) se sitúa en el rango óptimo de proliferación bacteriana (a diferencia de los depósitos de agua fría < 20 °C). Exige:
  - Etapa de apoyo térmico a **≥ 60 °C** antes de distribuir ACS a duchas o lavabos (el tanque solo precalienta).
  - Desinfección controlada continua (cloración/biocida autorizado con medición de cloro libre y pH) o choques térmicos periódicos a **70 °C** (muy costosos energéticamente en ~200 m³).
  - Renovación, purga y analíticas periódicas dentro de un plan de control sanitario y mantenimiento preventivo específico.
- **Estacionalidad y aprovechamiento limitado:** en verano la residencia está casi vacía y al carecer de suelo radiante el calor no puede usarse para calefacción ni climatización.
- **Elevado CAPEX e infraestructura pesada:** coste de ~95.000–190.000 € (sin contar sistemas anti-Legionella ni OPEX) y necesidad de cimentación armada para ~196 toneladas y estudio geotécnico.
- **Largo periodo de retorno:** ~6–19 años (~11 años de media, o más en términos netos).

---

## 5. Conclusiones

Aunque la propuesta resulta atractiva desde la perspectiva de la economía circular y la Agenda 2030, **se descarta su inclusión en el presupuesto base de licitación del CPD**. Los motivos determinantes son:

1. El elevado **CAPEX** del tanque calorifugado y su cimentación (~95.000 – 190.000 € orientativos, sin costes sanitarios ni OPEX).
2. La **estacionalidad** de la demanda (verano con la residencia casi vacía) y la limitación de usos (solo precalentamiento de ACS y lavandería).
3. Los exigentes **requisitos sanitarios frente a *Legionella*** (RD 487/2022).
4. Un **retorno económico largo** (~6–19 años brutos; ~11 años en escenario medio).

En consecuencia, se concluye que resulta más eficiente priorizar **medidas estándar dentro del propio CPD**, tales como el **confinamiento de pasillo frío**, el uso de **variadores EC** y el aprovechamiento de ***free cooling*** cuando las condiciones climáticas de Huelva lo permitan.
