# Ugreen AX900 (AIC8800D80) - Guía de Instalación y Desinstalación

Este directorio contiene el driver para el adaptador USB WiFi Ugreen AX900, empaquetado como un archivo `.deb` con soporte DKMS.

## Requisitos Previos

Para que la instalación sea exitosa, necesitas conexión a internet temporal (ya sea por cable de red u otro adaptador WiFi) para poder descargar las dependencias de compilación.

## 🟢 Cómo Instalar

Existen dos formas de instalar el driver:

### Opción 1: Usando el script de instalación automática (Recomendado)

Hemos incluido un script que simplifica todo el proceso y maneja errores previos automáticamente:

1. Abre tu terminal.
2. Navega a esta carpeta:
   ```bash
   cd /ruta/a/esta/carpeta/ugreen
   ```
3. Ejecuta el script con permisos de administrador:
   ```bash
   sudo ./install_v2.sh
   ```
4. El script purgará cualquier instalación rota, descargará las dependencias (`dkms`, `linux-headers`) e instalará el driver limpio.

### Opción 2: Instalación manual paso a paso

Si prefieres hacerlo manualmente, ejecuta estos comandos:

1. Instala las dependencias necesarias:
   ```bash
   sudo apt update
   sudo apt install -y dkms linux-headers-$(uname -r)
   ```
2. Instala el paquete `.deb` (asegúrate de usar la versión correcta, ej: `2.0.1-1`):
   ```bash
   sudo dpkg -i ugreen-ax900-dkms_2.0.1-1_all.deb
   ```
3. Si `dpkg` reporta falta de dependencias, arréglalas con:
   ```bash
   sudo apt-get -f install
   ```

### Verificación post-instalación

Conecta el adaptador USB WiFi y corre:
```bash
dkms status | grep aic8800
ifconfig
```
El adaptador debería aparecer como `wlan0` o `wlan1`. El driver sobrevivirá a las actualizaciones de kernel gracias a DKMS.

---

## 🔴 Cómo Desinstalar

Si deseas remover el driver del sistema por completo:

1. Abre tu terminal.
2. Ejecuta el siguiente comando para desinstalar el paquete usando el gestor de paquetes de Ubuntu/Linux Mint:
   ```bash
   sudo apt remove --purge ugreen-ax900-dkms
   ```
   *(Si por alguna razón `apt` falla, puedes usar `sudo dpkg --remove --force-all ugreen-ax900-dkms`)*

3. El sistema DKMS de Linux se encargará automáticamente de eliminar los módulos compilados del kernel y las configuraciones relacionadas.
