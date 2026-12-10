# Informe Técnico: Reconocimiento de Red y Auditoría de Puertos con Nmap

## 1. Objetivo
Identificar dispositivos activos, sistemas operativos y servicios expuestos en una red local mediante el uso de herramientas de exploración y escaneo de puertos, evaluando la superficie de ataque inicial.

## 2. Entorno y Herramientas
- **Sistema Operativo:** Linux (Ubuntu / Kali)
- **Herramientas:** Nmap, Zenmap (interfaz gráfica oficial)
- **Red de Pruebas:** Subred aislada `10.10.20.0/24` y `192.168.56.1/24`

## 3. Procedimiento y Comandos Ejecutados
Se ejecutaron diversos tipos de sondeos para evaluar el comportamiento de los equipos frente a diferentes niveles de sigilo y agresividad:

- Barrido de IPs básico (Ping scan):
  ```bash
  nmap -sP 10.10.20.*
  ```
- Barrido ARP para descubrimiento local de alta velocidad:
  ```bash
  nmap -sP -PR 10.10.20.*
  ```
- Escaneo rápido de puertos específicos (ej. HTTP y FTP) en la red:
  ```bash
  nmap -p 80,21 10.10.20.*
  ```
- Análisis detallado con control de timing y detección de huella de sistema operativo (OS Fingerprinting):
  ```bash
  nmap -vv -PE -Pn -O 10.10.20.0/24
  ```
- Ejecución de scripts avanzados de NSE (Nmap Scripting Engine) para detección de vulnerabilidades conocidas y servicios de autenticación:
  ```bash
  nmap --script auth,vuln 10.10.20.45
  ```

## 4. Resultados Obtenidos
- Se mapearon con éxito todos los hosts activos en la subred.
- Se identificaron los servicios en ejecución y las versiones de sistemas operativos de los servidores objetivo.
- Los scripts de NSE detectaron potenciales vulnerabilidades de software obsoleto en los servicios expuestos.

## 5. Medidas de Mitigación
- **Segmentación de Red:** Aislar servicios críticos mediante VLANs y cortafuegos perimetrales.
- **Filtrado de Puertos:** Ocultar puertos no esenciales mediante reglas estrictas de firewall (iptables / UFW).
- **Hardening de Servicios:** Actualizar regularmente los demonios de red y deshabilitar banners informativos que revelen versiones de software.
