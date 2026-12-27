## Alcance y exclusiones
Nuevo CPD en Campus del Carmen (anexo Alan Turing)
Prevalece Revisión de alcance definitivo (2018)
Incluye: racks, pasillo frío, eléctrica interior, clima 2N, PCI, accesos, monitorización
Incluye (pliego 2015): CT, acometida MT/BT, grupo electrógeno 450 kVA
Incluye (pliego 2013): fibra campus 10G, Cat. 6a edificio anexo, fibra CPD
Excluidos: obra civil interior, suelo técnico, puertas
Excluidos (Rev. 2018): cableado datos CPD, extinción por gas, ATS/STS, 3.º y 4.º SAI
Excluidos: 2.º transformador CT (2015), electrónica activa y racks existentes (2013)

## Obra civil y espacio
Superficie total CPD: 220 m²
- Sala IT central: ~170 m²
- 2 salas técnicas (A y B): ~25 m² c/u
Capacidad sala IT: 20 racks iniciales + reserva 32 (total 52)
Altura útil base: 2,60 m | Falso suelo: 50 cm | Falso techo: 40 cm
Puerta principal: 150 cm ancho | Sin ventanas ni acceso exterior directo
4 puertas con control biométrico
Instalaciones sala IT suspendidas del techo (carril acero)
Enfriadoras en cubierta: 3400×1220×1640 mm | 1384 kg (1620 kg c/kit)
Climatizadoras IT: 1410×860×1890 mm | 374 kg | bancada H=400 mm
CT prefabricado exterior: ~6,90×2,50 m
Zanja MT: 1,5 m profundidad con cama de arena
Canalizaciones campus nuevas: 150 m + 25 m (ETSI) y 50 m + arqueta (CPD), 4 tubos Ø 110 mm

## Procesamiento y almacenamiento
No aplica / no cubierto en ningún documento

## Comunicaciones y cableado
20 racks 800×1200 mm *(ref. pliego: Rittal TS-IT)*, sin laterales ni puerta frontal
Confinamiento pasillo frío 1200 mm, 2 puertas dobles, paneles policarbonato
Fibra CPD desde Rack Fibra (26 paneles × 24 SC = 624 SC):
- 18 tiradas × 24 fibras OM3 a racks servidores
- 3×24 OM3 + 3×24 SM (144 fibras) a Alan Turing
- 1×24 OM3 + 1×24 SM (48 fibras) a edificio anexo
Edificio anexo: 120 tomas RJ45 Cat. 6a + 1 rack 42U (800×800 mm)
Campus 10 Gbps: anillo troncal (CPD–ETSI–Pérez Quintero) + 11 edificios (+5 mejora)
Fibra exterior: ≥12 fibras, armadura acero, antirroedores, antihumedad, libre halógenos, UV
Electrónica activa (pliego 2010): 300 puertos 100/1000 Mbps + enlace troncal 10 Gbps

## Climatización
Arquitectura: aire-agua redundancia 2N (Tier III)
Circuito hidráulico duplicado en PPR termofusionado
Consigna base pasillo frío: 22 °C ± 3 °C | 50 % ± 10 % HR
2 enfriadoras en cubierta *(ref. pliego: Hitecsa EWXA 3501.2)*:
- 94,9 kW frío c/u | EER 2,62 | ESEER 3,78 | R410A (23,5 kg)
- 2 compresores Scroll (3 etapas) | 41.600 m³/h | inercia 300 l | 36,2 kW abs.
4 climatizadoras precisión *(ref. pliego: ACP MWVE 154 CW)*, 2/sala:
- 50,8 kW sensibles c/u (32 °C / 30 % HR retorno, agua 10/15 °C, SHR 1,00)
- 10.500 m³/h | filtros G4 | válvula 3 vías | MODBUS-RTU + TCP/IP
2 fancoils en salas técnicas *(ref. pliego: Airwell VH2N-07 2T)*

## Subsistema eléctrico
Previsión potencia acometida: 365 kW Nuevo CPD (245 sala + 120 edificio) + 120 kW Alan Turing
Red MT: doble circuito 6×150 mm² RHZ1 12/20 kV
CT: celdas SF6 24 kV + 1 transformador 630 kVA (20/0,42 kV) + hueco 2.º trafo
Grupo electrógeno *(ref. pliego: Electra Molins EMV-450)*:
- 450 kVA / 360 kW emergencia | 1500 rpm | depósito 750 l | LWA 97 dB(A)
- Conmutador Red-Grupo tetrapolar 800 A / 400 V | puerto RJ45
Interior CPD: 2 cadenas independientes (A y B) en 1+1 (Tier III)
2 cuadros eléctricos *(ref. pliego: Schneider Prisma)* 400 A, Icw 85 kAeff/1 s, Ipk 127 kA
2 SAIs On-Line doble conversión *(ref. pliego: Schneider-APC Galaxy 5500)*:
- 80 kVA / 72 kW c/u | 10 min autonomía | eficiencia 93,4 % | reserva para 4 SAIs
4 blindobarras *(ref. pliego: Schneider Canalis 160)* + 40 cofres 32 A clase A Si
20 PDUs monitorizadas Zero U 32 A *(ref. pliego: Rittal Metered PDU)*: 20×C13 + 6×C19
1 analizador de red en cabecera *(ref. pliego: Schneider PM810)*

## Monitorización y seguridad
1 central monitorización web *(ref. pliego: Schneider-APC NetBotz 570)*
6 sensores Tª/HR | 2–4 sondas de agua | 2 cámaras vigilancia
Protocolos: SNMP, HTTP/HTTPS, SMTP, MODBUS-RTU, TCP/IP | alertas email/SMS
4 detectores precoces incendio por aspiración *(ref. pliego: VESDA Laserfocus 250)*:
- 2 en sala IT (perímetro + filas) | 1 en cada sala técnica
- Extinción por gas eliminada
4 terminales biométricos huella *(ref. pliego: ZkSoftware IN01)* + licencia software

## Normativas y estándares
Tier III (Uptime Institute) en clima y electricidad
RD 337/2014 (AT) y RD 842/2002 (REBT)
UNE 21428 (transformador) | UNE-EN 60439.1 / CEI 439.1 / CEI 529 (cuadros)
ISO 8528-1 (grupo electrógeno) | EUROVENT (enfriadoras)
Marcado CE y Directivas 2000/14/CE, 2006/42/CE, 2006/95/CEE, 2004/108/CE
Certificación Cat. 6a | entrega documental ODF / PDF

## Plazos, garantías y presupuesto
Presupuesto base CPD (2010): 600.000 € (sin IVA)
Presupuesto cableado (2013): 140.000 € (sin IVA)
Presupuesto acometida eléctrica (2015): 141.123,81 € ejec. / 170.758,81 € c/IVA
Plazo CPD (Rev. 2018): 139 días (acopio 30 d + despliegue 40 d + validación 5 d)
Plazo acometida eléctrica (2015): 60 días
Garantía CPD: 2 años (desde entrega en almacén) | atención 8×5 NBD | recepción 24×7
Garantía cableado: 2 años instalación (NBD) + 15 años fabricante Cat. 6a + bolsa 500 h
Formación CPD: 5 cursos × 4 h (20 h)

## Cambios clave (rev. 2018)
Superficie: 156 m² → 220 m² (sala IT 170 m² + 2 salas técnicas 25 m² c/u)
Racks: 750–800×1000–1100 mm con puertas → 800×1200 mm sin puertas frontales ni laterales
SAI: 1× ≥110 kVA → 2× 80 kVA (1+1) con reserva hasta 4 SAIs
ATS en racks: obligatorio → excluido
Clima: 22 °C ± 3 °C en grupo → 2N aire-agua (Tier III): 2 enfriadoras + 4 UTAs + 2 fancoils
Cableado datos CPD: incluido → excluido (cubierto por pliego cableado 2013)
PCI y seguridad: no especificado → 4 aspiración (sin gas) + 4 biométricos + 2 cámaras
Plazo CPD: 3 meses → 139 días (~8 meses calendario)
