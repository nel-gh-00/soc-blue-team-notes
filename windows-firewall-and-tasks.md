# Informe Técnico: Bastionado de Firewall de Windows, Servicios de Red y Tareas Automatizadas

## 1. Objetivo
Implementar y auditar directivas de seguridad en el cortafuegos de Windows (Windows Defender Firewall con Seguridad Avanzada), gestionar el control de acceso en servicios de red y recursos compartidos (SMB y RDP), y desplegar automatizaciones operativas basadas en eventos del sistema mediante el Programador de Tareas (*Task Scheduler*).

## 2. Entorno y Herramientas
- **Sistema Operativo:** Windows 11 Enterprise / Pro
- **Herramientas de Gestión:** Consola de Firewall Avanzado (`wf.msc`), Símbolo del sistema (`cmd.exe`), PowerShell, Programador de tareas (`taskschd.msc`), Cliente de Escritorio Remoto (`mstsc.exe`).
- **Segmento de Red / Direccionamiento:** Entorno de red local con hosts de prueba (ej. `10.10.10.38/24`).

---

## 3. Procedimiento y Comandos Ejecutados

### 3.1. Bastionado y Gestión del Firewall de Windows (`wf.msc`)

1. **Permisión Controlada de Tráfico ICMPv4 (Ping):**
   - Habilitación de la regla predefinida de entrada para permitir la verificación de conectividad dentro del segmento local sin exponer otros servicios:
     - Regla: `Archivos e impresoras compartidos (petición eco: ICMPv4 de entrada)`.
     - Comando equivalente en PowerShell:
       ```powershell
       Enable-NetFirewallRule -DisplayName "Archivos e impresoras compartidos (petición eco: ICMPv4 de entrada)"
       ```
     - Comando equivalente con `netsh`:
       ```cmd
       netsh advfirewall firewall set rule name="Compartir archivos e impresoras (solicitud de eco: ICMPv4 de entrada)" new enable=Yes
       ```

2. **Aislamiento y Bloqueo Bidireccional por Aplicación:**
   - Creación de reglas restrictivas para anular cualquier tráfico entrante o saliente generado por un binario específico (caso de uso con Microsoft Edge):
     - Binario: `C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe`
     - Acción: Bloquear la conexión (*Block connection*) para todos los perfiles (Dominio, Privado, Público).
     - Comandos equivalentes en PowerShell:
       ```powershell
       # Regla de salida (Outbound)
       New-NetFirewallRule -DisplayName "Bloqueo Saliente - Microsoft Edge" -Direction Outbound -Program "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe" -Action Block
       
       # Regla de entrada (Inbound)
       New-NetFirewallRule -DisplayName "Bloqueo Entrante - Microsoft Edge" -Direction Inbound -Program "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe" -Action Block
       ```

3. **Exportación e Importación de Líneas Base de Seguridad (Directivas WFW):**
   - Para estandarizar políticas entre estaciones de trabajo o servidores, se respaldó la configuración completa del firewall en un archivo de directiva `.wfw`:
     - Interfaz gráfica: `wf.msc` > *Acción* > *Exportar directiva* / *Importar directiva*.
     - Comando equivalente:
       ```cmd
       netsh advfirewall export "C:\Backup\FirewallPolicy_Baseline.wfw"
       netsh advfirewall import "C:\Backup\FirewallPolicy_Baseline.wfw"
       ```

4. **Auditoría y Activación de Registros de Tráfico (Logging):**
   - Configuración del cortafuegos para registrar paquetes descartados (*dropped packets*) y conexiones permitidas en los perfiles de Dominio, Privado y Público:
     - Configuración GUI: *Propiedades de Windows Defender Firewall* > *Personalizar registro*.
     - Fichero de log generado: `C:\Windows\System32\LogFiles\Firewall\pfirewall.log`
     - Inspección del log en consola:
       ```cmd
       type C:\Windows\System32\LogFiles\Firewall\pfirewall.log
       ```
     - Configuración equivalente con PowerShell:
       ```powershell
       Set-NetFirewallProfile -Profile Domain,Private,Public -LogBlocked True -LogAllowed True -LogFileName "%systemroot%\system32\LogFiles\Firewall\pfirewall.log"
       ```

---

### 3.2. Configuración de Red, RDP y Recursos Compartidos (SMB)

1. **Inspección de Interfaces y Direccionamiento IP:**
   - Verificación de direccionamiento IP y puerta de enlace asignada:
     ```cmd
     ipconfig /all
     ```

2. **Administración Remota mediante RDP:**
   - Habilitación del servicio de Escritorio Remoto en el host de destino (*Configuración > Sistema > Escritorio remoto*).
   - Establecimiento de sesión de administración remota desde la máquina cliente hacia `10.10.10.38` mediante el cliente nativo:
     ```cmd
     mstsc /v:10.10.10.38
     ```

3. **Despliegue de Carpeta Compartida SMB con Control de Acceso Granular:**
   - Creación del directorio y configuración del recurso compartido aplicando el principio de mínimo privilegio:
     - Permisos de Recurso Compartido (*Share Permissions*): Lectura restringida a `Todos` (*Everyone*).
     - Permisos de Seguridad NTFS (*ACLs*): Concesión de permiso de **Control Total** (*Full Control*) exclusivamente al usuario autenticado de administración (`NuevoUsuario`).
   - Validación del recurso mediante ruta UNC desde el host cliente:
     ```cmd
     \\10.10.10.38\DanielJuanmanuel
     ```

4. **Mapeo Persistente de Unidad de Red:**
   - Montaje de la carpeta compartida en el host cliente bajo la letra de unidad `Z:` con credenciales específicas:
     - GUI: *Este Equipo* > *Conectar a unidad de red*.
     - Comando equivalente:
       ```cmd
       net use Z: \\10.10.10.38\DanielJuanmanuel /user:NuevoUsuario /persistent:yes
       ```

---

### 3.3. Automatización Defensiva y Tareas Basadas en Eventos (*Task Scheduler*)

1. **Respaldo Automatizado del Sistema:**
   - Tarea programada recurrente diaria para invocar la utilidad de copias de seguridad de Windows:
     - Acción: Ejecución de `wbadmin.exe` para respaldos automatizados.

2. **Ejecución al Inicio de Sesión (*Logon Trigger*):**
   - Tarea vinculada al disparador "Al iniciar la sesión" para el despliegue automático del entorno de trabajo y herramientas corporativas/educativas.

3. **Automatización Basada en Eventos de Hardware (Kernel-PnP):**
   - Configuración de un disparador ante inserción de dispositivos extraíbles (pendrives USB):
     - Registro: `Sistema`
     - Origen (*Provider*): `Kernel-PnP`
     - Id. de Evento (*Event ID*): `2023`
   - Acción ejecutada (identificación y copia mediante PowerShell):
     ```cmd
     powershell -Command "Get-WmiObject Win32_LogicalDisk | Where-Object {$_.DriveType -eq 2}"
     ```
     *(La propiedad `DriveType -eq 2` filtra específicamente unidades de almacenamiento extraíble).*

4. **Gestión de Energía y Apagado Condicional (Kernel-Power):**
   - Mecanismo para mitigar el consumo y riesgos de equipos desatendidos en suspensión prolongada:
     - Registro: `Sistema`
     - Origen (*Provider*): `Kernel-Power`
     - Id. de Evento (*Event ID*): `42` (transición a suspensión / *Sleep state*).
     - Parámetro de activación: Retraso programado de 1 hora.
     - Acción de apagado seguro:
       ```cmd
       shutdown -s -t 0
       ```

---

## 4. Resultados Obtenidos
- **Control de Perímetro:** Se aisló con éxito el tráfico ICMP y se restringió la comunicación de red del binario objetivo (`msedge.exe`), verificando el bloqueo tanto en conexiones salientes como entrantes.
- **Portabilidad de Reglas:** La directiva `.wfw` exportada se importó de manera íntegra en un segundo nodo Windows, asegurando la consistencia de las reglas de cortafuegos en la infraestructura.
- **Visibilidad y Trazabilidad:** El archivo `pfirewall.log` registró de forma efectiva las solicitudes de conexión aprobadas y los paquetes descartados, permitiendo una rápida auditoría forense y de red.
- **Compartición Segura:** Se validó que los permisos NTFS prevalecen sobre los permisos compartidos, permitiendo que únicamente `NuevoUsuario` pudiera escribir y crear ficheros en la unidad mapeada `Z:`.
- **Automatización por Eventos:** El Programador de Tareas respondió exitosamente a eventos de bajo nivel del kernel (`Kernel-PnP` 2023 y `Kernel-Power` 42), activando scripts específicos sin requerir intervención manual continua.

---

## 5. Medidas de Mitigación y Buenas Prácticas Defensivas
- **Principio de Mínimo Privilegio en Cortafuegos:** Deshabilitar reglas abiertas por defecto (`Allow Any`) y crear reglas basadas en hashes o rutas absolutas de binarios firmados.
- **Centralización de Logs (SIEM):** Reenviar el archivo `pfirewall.log` y los eventos del sistema (Event IDs 2023, 42, 4624) a una plataforma SIEM (como Splunk o Elastic/Wazuh) para correlación de incidentes.
- **Protección SMB frente a Amenazas Laterales:** Deshabilitar SMBv1 en toda la organización, requerir firma SMB (*SMB Signing*) y restringir el acceso a recursos compartidos a redes de gestión dedicadas.
- **Auditoría de Tareas Programadas:** Monitorizar la creación de tareas programadas (Event ID 4698), ya que son comúnmente utilizadas por adversarios para persistencia (*MITRE ATT&CK T1053*).
