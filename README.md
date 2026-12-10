# SOC & Blue Team Security Notes

Repositorio de ciberseguridad defensiva (*Blue Team*), análisis de sistemas, hardening de infraestructuras y casos prácticos de auditoría técnica. Este directorio recopila scripts automatizados de bastionado e informes profesionales (*write-ups*) orientados a perfiles de **Operador SOC Junior, Soporte N1 y Técnico de Sistemas y Seguridad**.

---

## 📑 Índice de Contenidos

### 🛡️ Automatización y Bastionado (Scripts)
1. **`linux-server-hardening.sh`**
   - **Descripción:** Script de endurecimiento (*hardening*) automatizado para sistemas Linux. Configura reglas restrictivas en el cortafuegos UFW, deshabilita el acceso root y la autenticación por contraseña en el demonio SSH, y asegura los permisos en ficheros críticos del sistema (`/etc/shadow`, `/etc/passwd`, etc.).

### 📝 Informes Prácticos y Auditorías (*Write-ups*)
2. **`network-reconnaissance-nmap.md`**
   - **Descripción:** Informe técnico sobre descubrimiento de hosts, barridos IP y ARP, escaneo avanzado de puertos, detección de versiones/sistemas operativos y ejecución de scripts NSE (Nmap Scripting Engine) para identificación de vulnerabilidades.
3. **`arp-spoofing-wireshark-analysis.md`**
   - **Descripción:** Demostración y análisis de un ataque de intermediario (*MitM*) mediante envenenamiento ARP utilizando Ettercap, combinado con la captura e inspección de tráfico no cifrado en Wireshark.
4. **`physical-access-bios-security-bypass.md`**
   - **Descripción:** Evaluación de los riesgos derivados del acceso físico al hardware y manipulación de la BIOS/UEFI. Incluye análisis de métodos de evasión de contraseñas de arranque y contramedidas basadas en Cifrado de Disco Completo (FDE).
5. **`password-cracking-rainbow-tables.md`**
   - **Descripción:** Auditoría de robustez de credenciales NTLM mediante técnicas de descifrado offline con tablas precalculadas (*rainbow tables*) utilizando Ophcrack Live CD, evaluando el impacto de contraseñas débiles.
6. **`file-encryption-system-integrity.md`**
   - **Descripción:** Implementación de cifrado a nivel de sistema de archivos con EFS en entornos NTFS, gestión de claves de recuperación y comprobación de la integridad del sistema operativo mediante *System File Checker* (SFC) y hashes criptográficos.
7. **`windows-firewall-and-tasks.md`**
   - **Descripción:** Bastionado del Firewall de Windows con Seguridad Avanzada, gestión de directivas (.wfw), auditoría de logs de tráfico (pfirewall.log), control de acceso en recursos compartidos SMB/RDP y automatización defensiva mediante el Programador de Tareas ante eventos del kernel.

---

## ⚙️ Pautas de Ejecución y Buenas Prácticas

- **Scripts de Bastionado (`.sh`):**
  - Deben revisarse y ejecutarse con privilegios de superusuario (`sudo`) en entornos controlados de preproducción o laboratorio antes de su aplicación en servidores corporativos.
  - Asegurar permisos de ejecución previos: `chmod +x linux-server-hardening.sh`
- **Reproducción de Prácticas (*Write-ups*):**
  - Los procedimientos descritos están diseñados para laboratorios aislados y auditorías autorizadas. No deben ejecutarse contra infraestructuras de producción sin consentimiento explícito.
  - Se recomienda el uso de hipervisores locales (VirtualBox / KVM) y redes virtuales segmentadas.
