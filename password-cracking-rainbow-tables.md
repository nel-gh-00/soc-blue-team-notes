# Informe Técnico: Auditoría de Contraseñas NTLM mediante Rainbow Tables

## 1. Objetivo
Evaluar la robustez del almacenamiento de contraseñas del sistema operativo mediante técnicas de descifrado offline utilizando bases de datos precalculadas (*rainbow tables*).

## 2. Entorno y Herramientas
- **Sistema Operativo:** Windows (creación de cuentas de prueba con distinta complejidad) y entorno Live de auditoría.
- **Herramientas:** Ophcrack Vista Live CD, Tablas arcoíris (*Rainbow Tables* NTLM).

## 3. Procedimiento y Comandos Ejecutados
1. **Aprovisionamiento de Cuentas:** Creación de usuarios en Windows con contraseñas de diversos niveles de complejidad (alfanuméricas, cortas, con caracteres especiales).
2. **Carga de Herramienta de Auditoría:** Inicio de la máquina virtual con la ISO de Ophcrack y carga de tablas rainbow optimizadas para hashes NTLM.
3. **Configuración de Parámetros de Arranque:** Ajuste de opciones de compatibilidad en la consola de arranque de la herramienta:
   ```text
   acpi=off noapic nomodeset
   ```
4. **Montaje y Descifrado:** Localización de las tablas precalculadas en el medio óptico, carga de la base de datos SAM de Windows e inicio del proceso de recuperación de claves.

## 4. Resultados Obtenidos
- Se demostró que las contraseñas débiles o de longitud reducida son descifradas en segundos mediante el uso de *rainbow tables*, independientemente de su complejidad aparente si son cortas.
- Las contraseñas robustas y largas resistieron con éxito el ataque por tablas precalculadas.

## 5. Medidas de Mitigación
- **Políticas de Longitud y Complejidad:** Exigir contraseñas de al menos 12-14 caracteres que combinen mayúsculas, minúsculas, números y símbolos.
- **Políticas de Bloqueo de Cuenta:** Configurar umbrales de bloqueo temporal tras intentos fallidos de inicio de sesión.
- **Uso de Salting y Funciones Derivadas:** Utilizar algoritmos modernos de hashing con *salt* aleatorio (como Argon2 o PBKDF2) en aplicaciones corporativas para invalidar el uso de *rainbow tables*.
