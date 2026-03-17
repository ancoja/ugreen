# Ugreen AX900 (AIC8800D80) - Linux DKMS Driver 🐧📶

Este repositorio contiene un driver empaquetado y modificado para hacer funcionar el adaptador USB WiFi 6 **Ugreen AX900 (Chipset AIC8800D80)** en sistemas Linux de forma nativa usando DKMS.

A diferencia del driver original que se rompía con cada actualización del sistema, esta versión está integrada con **DKMS (Dynamic Kernel Module Support)**. Esto significa que el driver se recompilará e instalará automáticamente cada vez que tu distribución actualice el kernel de Linux.

## ✨ Características

- **Soporte WiFi 6 (802.11ax)**: Hasta 1.2 Gbps de velocidad.
- **Dual Band**: Compatible con redes de 2.4 GHz y 5 GHz.
- **Preparado y empaquetado (Paquete `.deb`)**: Instalación en 1 click para sistemas basados en Debian/Ubuntu (Mint, Pop!_OS, etc).
- **Auto-mantenimiento (DKMS)**: Sobrevive a las actualizaciones del Kernel.
- **Modprobe automatico**: Detecta al instante que conectas el adaptador USB y carga el firmware necesario automáticamente.

---

## 📦 Descarga e Instalación

### Requisitos Previos
Necesitarás conexión a internet temporal (ya sea por cable de red u otro adaptador WiFi) para poder descargar las dependencias de compilación iniciales (`dkms`, `linux-headers`).

### Instalación usando el Script Automático (Recomendado)

Clona este repositorio o descarga esta carpeta. Hemos incluido un script que simplifica absolutamente todo el proceso:

1. Abre tu terminal.
2. Navega a la carpeta clonada:
   ```bash
   cd ugreen-ax900-dkms
   ```
3. Ejecuta el script de instalación con permisos de administrador:
   ```bash
   sudo ./install_v2.sh
   ```
4. El script se encargará de purgar viejas instalaciones, descargar dependencias e instalar el módulo nuevo de forma nativa.

### Instalación Manual (Avanzado)

Si prefieres instalar el paquete por tu cuenta sin el script automatizado:

1. Instala las dependencias estandar:
   ```bash
   sudo apt update
   sudo apt install -y dkms linux-headers-$(uname -r)
   ```
2. Instala el paquete `.deb`:
   ```bash
   sudo dpkg -i ugreen-ax900-dkms_2.0.1-1_all.deb
   ```
3. *(Opcional)* Si `dpkg` reporta falta de dependencias u otros errores:
   ```bash
   sudo apt-get -f install
   ```

---

## 🛠 Verificación

Una vez finalizada la instalación y con el adaptador AX900 conectado a un puerto USB 3.0:

```bash
# Deberías ver el módulo aic8800 como "installed"
dkms status | grep aic8800

# Debería aparecer una nueva interfaz inalámbrica (como wlan0 o wlan1)
ifconfig
```

---

## 🗑️ Desinstalación

Si necesitas desinstalar el driver por completo de tu sistema, puedes usar el gestor de paquetes de Ubuntu:

```bash
sudo apt remove --purge ugreen-ax900-dkms
```
El sistema eliminará los módulos, limpiará el árbol de DKMS y borrará los archivos de firmware asociados.

---

## 📄 Créditos y Licencia

El código fuente base de los controladores pertenece a sus respectivos creadores (basado en el código fuente original de `saarp/CM762_Driver`).
Este paquete ha sido modificado y estructurado con el propósito de ofrecer soporte DKMS estable en entornos Linux de escritorio modernos.
