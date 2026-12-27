# Puntos Claves

## Contexto del Proyecto (CPD UHU)
- Campus El Carmen (Universidad de Huelva); 20 racks de 42U.
- Red: 1 Gbps acceso / 10 Gbps troncal.
- Presupuesto base de licitación: ~600.000 €.

## Hiperconvergencia (HCI) — Caso TFM (Cloud CADI)
- Partida: 3 capas obsoletas (vSphere 5.1, FC 8 Gbps, cabina IBM Storwize V7000 Gen 2).
- Problemas detectados: picos de 22.275 IOPS con latencia ~200 ms, falta de HA real, rigidez de VLANs, alto coste de mantenimiento y soporte fragmentado.
- Comparativa: VMware vSAN (Dell EMC VxRail) vs. Nutanix vs. HPE SimpliVity.
- Elección: **VMware vSAN + Dell EMC VxRail** (soporte único, *Automated LCM*, menor curva de aprendizaje).
- Migración: en caliente (*shared-nothing* vMotion) con 2 vCenters en 1 dominio SSO (ELM).
- Limitación del TFM: sin benchmarks físicos propios ni presupuesto en euros (restricciones COVID-19).

## Aplicabilidad de HCI en la UHU (Nota de Discusión)
- Ventajas HCI: simplicidad de gestión, alta disponibilidad y rendimiento en virtualización general, VDI y BBDD.
- Riesgos HCI: escalado acoplado (caro para datos fríos/*backups*), *vendor lock-in* y mayor CAPEX inicial (*all-flash*).
- Alternativa recomendada: **arquitectura híbrida (HCI acotado + NAS 10G)**.
  - HCI: cómputo y almacenamiento crítico.
  - NAS 10G: *backups*, ISOs y datos fríos (bajo €/TB) + definición clara de RPO/RTO.
- Pendiente decidir en grupo: modelo (SAN vs. híbrido vs. solo teórico), fabricante, topología 10G/VLAN y encaje en ~600.000 €.

## Recuperación Térmica del CPD (Anexo)
- Propuesta: circuito secundario desacoplado con tanque calorifugado exterior (5 m × 10 m; ~180 m³ útiles; ~196 t lleno) para precalentar ACS y lavandería de la residencia (~10 m, ~430 plazas) y reponer piscina (150 m³).
- CAPEX adicional: ~95.000 – 190.000 € (sin anti-Legionella ni OPEX).
- Ahorro bruto estimado: ~9.900 – 16.400 €/año.
- Payback: ~6–19 años (~11 años de media).
- Riesgo crítico: proliferación de *Legionella* (35–50 °C; RD 487/2022) y alta estacionalidad en verano.
- Decisión: **descartado del presupuesto base**; priorizar **pasillo frío confinado, variadores EC y *free cooling***.
