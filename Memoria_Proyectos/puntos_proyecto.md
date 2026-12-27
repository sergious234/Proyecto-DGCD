## Propiedades de los proyectos
Entre 40-80 paginas
Indice general, Indice de figuras, Indice de tablas
No ponen anexos (estaria bien ponerlo, a Tallon le gustan los acronimos)
Clasificacion de disponibilidad Tier I-IV
Nivel-Tier
Superficie $m^2$
Sistemas de refrigeracion
Eficiencia energetica
Seguridad fisica
Proteccion contra incendios

## Diseño del CPD estandar
3-4 areas contiguas
    - Sala IT
    - Sala tecnica para climatizacion/SAI/extencion
    - Sala de operadores
    - Sala exterior para grupo electrogeno y deposito de combustible
Falso suelo
Pasillo frio cerrado

## Sistema de almacenamiento
SAN predominante (FC, iSCSI 10G, FCoE)
NAS escalable 10G/40G (1 proyecto)
RAID 5 + RAID 1 en pares de cabinas
RAID 6 (doble paridad)
Replicacion distribuida / doble cabina espejo
LVM para almacenamiento compartido en virtualizacion
No suelen detallar politicas de backup (RPO/RTO)

## Sistema de comunicaciones
Nucleo y agregacion colapsados (4/5 proyectos)
N-Tier 4 capas no colapsada (1 proyecto)
Extensores de matriz (FEX) en acceso
Fibra optica 10G/40G (SFP+ / QSFP+)
Cobre Cat 7 10GBase-T (1 proyecto)
Redundancia Dual-Homed + LACP / Port-Channel
VRRP / HSRP para puerta de enlace
Doble router de frontera hacia ISP

## Conf emuladores
Poca evidencia real en emulador (mayoria solo teoria)
Protocolos: VLAN/PVLAN, RSTP/PVRST, OSPF, BGP, VRRP/HSRP
Seguridad: QoS, ACLs, uRPF, Stateful Firewall, IDS
Comandos de red, firewall, hipervisor y cloud (1 proyecto)
Esquema de topologia en simulador + parametros (1 proyecto)

## Armarios
6 a 20 racks 19" (42U o 47U)
Puertas perforadas + doble PDU por rack
Paneles ciegos en U libres
Blades y cabinas abajo (peso y refrigeracion)
Espacio libre para posible expansion futura
Cableado por falso suelo (datos y potencia separados) o superior
Etiquetado basico o normalizado

## Climatizacion
CRAC / precision de expansion directa
Evaporativa indirecta o free cooling (datos climaticos locales)
Falso suelo tecnico + pasillo frio cerrado
Consignas ASHRAE (18-27 °C, humedad controlada)
Carga termica sensible (TI + iluminacion + personas + 5% electrico)
Redundancia N+1 o 2N en unidades interiores
Poca integracion SNMP en clima

## Monitorizacion
Ninguno usa DCIM unificado (todo distribuido)
SNMP en SAIs y switches
Servidor web en PLC (electrico/sensores)
Consola de hipervisor / cloud
PDUs monitorizables por web
Central de incendios + CCTV + biometria
Alertas por SMS y email

## Puntos que no tratan

Resumen ejecutivo
Glosario de acronimos
Planificacion temporal
Estado del arte
Clasificacion / enfoque tier

## Estrategias de los proyectos de la moodle

Procesamiento:
    - 100% Blade    96  nodos + virtualizacion + cloud IaaS
    - 100% Blade    144 nodos , 300 servidores
    - Hibrido       Blade 14  nodos + servidores rack 2U
    - Hibrido       Blade 160 nodos + rack 1U (140 nodos)
Almacenamiento:
    - SAN: SAS + RAID 5 + RAID 1 + LVM
    - SAN: iSCSI 10G+ replicacion dist.
    - SAN: Fibre Channel + RAID 6 + doble cabina
    - SAN: FCoE + RAID 5 + RAID 1 + LVM
    - SAN: 10G/40G + RAID 6
Arquitectura de red:
    - Nucleo colapsado 10G fibra
    - N-Tier 4 capas no colapsada
    - 2 capas: agregacion/nucleo colapsado + FEX
    - 3 niveles: nucleo/agregacion colapsado + FEX
Configuracion en emuladores
    - Comandos reales de red
    - Firewall
    - Hypervisor
    - Cloud
    - Lista de protocolos
    - Teoria por capas
Climatizacion:
    - CRAC + Pasillo frio
    - Suelo falso/tecnico
    - Chillers
    - Expansión directa

Sistema Electrico:
    - SAI
    - Grupo electrogeno
    - PCL
Monitorizacion / DCIM:
    - SNMP en equipos
    - Sala de operadores
    - Alertas SMS/email ante outages
    - CCTV
    - PDUs

Presupuestos:
    - Algunos trabajos cuentan mano de obra, otros no
    - Hay un trabajo de ~600k€ y otro de ~2M€
