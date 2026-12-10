# Informe Técnico: Evaluación de Seguridad Física, Bypass de BIOS y Protección de Arranque

## 1. Objetivo
Evaluar las debilidades de los mecanismos de control de acceso físico y de la configuración de la BIOS/UEFI en entornos virtuales y físicos, demostrando cómo un atacante con acceso a los soportes de arranque puede vulnerar el sistema, y establecer contramedidas de defensa en profundidad.

## 2. Entorno y Herramientas
- **Sistemas:** Entorno virtualizado (VirtualBox) y equipos físicos.
- **Herramientas:** Medios de instalación Live (Ubuntu Live CD), emulador de hardware 86Box.

## 3. Procedimiento y Comandos Ejecutados
1. **Manipulación del Orden de Arranque:** Configuración del hipervisor para priorizar la unidad óptica (CD/DVD Live) frente al disco duro principal.
2. **Arranque en Modo Live:** Inicio del sistema operativo autónomo desde el medio externo sin autenticarse en el sistema principal.
3. **Montaje de Particiones:** Acceso directo al almacenamiento interno para lectura y modificación de ficheros del sistema de archivos sin control de credenciales:
   ```bash
   mount /dev/sda1 /mnt/target
   ```
4. **Pruebas de Evasión de Contraseñas de BIOS:** Análisis de métodos de elusión física (reset de CMOS retirando la pila CR2032 o puenteando jumpers) y lógica (borrado de NVRAM en máquinas virtuales).

## 4. Resultados Obtenidos
- Se confirmó que una contraseña de BIOS por sí sola es insuficiente si el atacante tiene acceso físico al equipo o a los ficheros de configuración de la máquina virtual.
- Se pudo acceder a la lectura completa de los datos del disco duro montando la partición desde un entorno Live sin restricciones.

## 5. Medidas de Mitigación
- **Cifrado de Disco Completo (FDE):** Implementar BitLocker (Windows) o LUKS/dm-crypt (Linux) para garantizar que los datos en reposo sean ilegibles aunque se extraiga el disco o se arranque desde medios externos.
- **Seguridad Física Avanzada:** Ubicar los servidores en salas cerradas con control biométrico/tarjeta, instalar cerraduras en chasis y activar sensores de intrusión.
- **Bloqueo de Arranque y BIOS:** Deshabilitar el arranque por USB/CD, activar Secure Boot y proteger el acceso a la BIOS/UEFI y al gestor de arranque (GRUB) con contraseñas robustas.
