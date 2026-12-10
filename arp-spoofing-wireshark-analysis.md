# Informe Técnico: Ataque de Envenenamiento ARP y Análisis de Tráfico

## 1. Objetivo
Demostrar el impacto de un ataque de intermediario (MitM - Man-in-the-Middle) mediante suplantación ARP (*ARP spoofing*), interceptando y analizando el tráfico de red no cifrado con herramientas de captura de paquetes.

## 2. Entorno y Herramientas
- **Sistema Operativo Atacante:** Linux (Ubuntu)
- **Herramientas:** Ettercap, Wireshark
- **Equipos Involucrados:** Puerta de enlace (`10.10.20.1`) y equipo víctima (`10.10.20.172`), interfaz de red `wlp1s0`.

## 3. Procedimiento y Comandos Ejecutados
1. **Escaneo de Red:** Descubrimiento de direcciones MAC activas en el segmento de red local.
2. **Configuración de Envenenamiento:** Ejecución de Ettercap para redirigir el tráfico entre la víctima y el gateway, añadiendo ambos objetivos a los grupos de envenenamiento ARP.
3. **Captura y Filtrado de Tráfico:** 
   - Lanzamiento de Wireshark sobre la interfaz de red `wlp1s0`.
   - Aplicación de filtros de captura específicos para aislar el tráfico ARP e identificar anomalías de direcciones MAC duplicadas:
     ```wireshark
     arp
     ```
   - Inspección de credenciales y datos transmitidos en texto plano (HTTP, Telnet, FTP).

## 4. Resultados Obtenidos
- Se logró envenenar la caché ARP tanto de la víctima como del router, redirigiendo todo el tráfico a través de la máquina atacante.
- Se capturaron paquetes de protocolos no cifrados, evidenciando el riesgo de interceptación de credenciales en redes locales no segmentadas.

## 5. Medidas de Mitigación
- **Protección ARP Estática:** Configurar entradas ARP estáticas en equipos críticos para evitar la suplantación de la puerta de enlace.
- **Cifrado Obligatorio en Tránsito:** Forzar el uso de HTTPS, SSH, SFTP y VPNs para toda comunicación de red, evitando protocolos en texto plano.
- **Inspección Dinámica ARP (DAI):** Habilitar características de seguridad en switches gestionados (como DHCP Snooping y DAI) para bloquear paquetes ARP falsificados.
