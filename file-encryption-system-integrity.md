# Informe Técnico: Cifrado de Ficheros con EFS y Verificación de Integridad con SFC

## 1. Objetivo
Implementar mecanismos de cifrado a nivel de sistema de archivos (EFS) para proteger datos confidenciales frente a accesos no autorizados, y utilizar herramientas nativas (SFC) para comprobar la integridad de los ficheros del sistema operativo.

## 2. Entorno y Herramientas
- **Sistema Operativo:** Windows Pro / Enterprise (NTFS)
- **Herramientas:** `cipher.exe`, SFC (*System File Checker*), utilidades de hash (`Get-FileHash`, `sha256sum`).

## 3. Procedimiento y Comandos Ejecutados
1. **Cifrado de Ficheros y Carpetas con EFS:**
   - Cifrado de directorios mediante la herramienta nativa:
     ```cmd
     cipher /e C:\ConfidentialData\documento.txt
     ```
   - Creación y respaldo de claves de recuperación y certificados EFS:
     ```cmd
     cipher /r C:\Backup\EFS_Recovery_Key
     ```
2. **Verificación de Acceso de Usuarios:** Comprobación de que usuarios no autorizados en el sistema no pueden abrir los archivos cifrados sin el certificado correspondiente.
3. **Auditoría de Integridad del Sistema con SFC:**
   - Análisis y reparación de ficheros protegidos del sistema operativo:
     ```cmd
     sfc /scannow
     ```
   - Verificación estática sin reparación:
     ```cmd
     sfc /verifyonly
     ```
4. **Comprobación de Hashes Criptográficos:** Cálculo local de hashes SHA-256 para validar la integridad de ficheros críticos:
   ```powershell
   Get-FileHash -Path "C:\System\binary.exe" -Algorithm SHA256
   ```

## 4. Resultados Obtenidos
- Se verificó que EFS protege eficazmente los datos incluso ante la extracción física del disco, siempre que la clave privada no sea exportada indebidamente.
- La ejecución de SFC permitió escanear el almacén protegido (`dllcache`) y comprobar el estado de integridad de los binarios del sistema.

## 5. Medidas de Mitigación
- **Gestión Segura de Certificados:** Almacenar los certificados y claves privadas EFS en soportes externos seguros o TPM, evitando su almacenamiento predeterminado sin protección.
- **Monitorización de Integridad (FIM):** Implementar soluciones de monitorización continua de ficheros para detectar modificaciones no autorizadas en directorios del sistema.
