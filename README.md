# Windows 8.1 Recovery Partition Scripts

Scripts para crear y configurar una partición de recuperación (Recovery) optimizada en tablets con Windows 8.1.

## 📋 Descripción

Este conjunto de scripts automatiza la creación de una partición de recuperación personalizada en Windows 8.1, capturando una imagen optimizada del sistema y configurándola para Windows Recovery Environment (WinRE).

## 📁 Archivos incluidos

- **`CrearRecoveryOptimizado.bat`** - Script principal que crea la partición y captura la imagen
- **`CapturarOptimizadoWinPE.bat`** - Script para capturar imagen desde WinPE
- **`ConfigurarWinRE.bat`** - Script para configurar WinRE después de capturar la imagen
- **`diskpart_script.txt`** - Script de comandos para DiskPart

## 🚀 Uso

### Método 1: Proceso completo desde Windows

1. **Ejecutar como Administrador**: `CrearRecoveryOptimizado.bat`
2. El script automáticamente:
   - Reduce el disco para crear espacio (10GB)
   - Crea y formatea la partición Recovery
   - Captura una imagen optimizada del sistema
   - Configura WinRE para usar la imagen

### Método 2: Captura desde WinPE (recomendado para sistemas limpios)

1. Arrancar desde WinPE
2. Ejecutar: `CapturarOptimizadoWinPE.bat`
3. Reiniciar a Windows normal
4. Ejecutar como Administrador: `ConfigurarWinRE.bat`

## ⚙️ Características

- **Captura optimizada**: Excluye carpetas temporales y descargas
- **Tamaño eficiente**: Crea una partición de 10GB para la recuperación
- **Configuración automática**: Configura WinRE automáticamente
- **Compatibilidad**: Diseñado específicamente para Windows 8.1

## ⚠️ Requisitos previos

- Windows 8.1
- Permisos de Administrador
- Al menos 10GB de espacio libre en disco
- DISM (Deployment Image Servicing and Management) disponible

## 📌 Notas importantes

- **Siempre hacer backup** antes de ejecutar estos scripts
- Los scripts modifican las particiones del disco
- La letra de unidad `R:` se asigna a la partición Recovery
- Diseñado para tablets con Windows 8.1

## 🔍 Verificación

Para verificar la configuración de WinRE después de ejecutar los scripts:

```cmd
reagentc /info
```

## ⚙️ Personalización

Puedes modificar:
- El tamaño de la partición (línea `shrink desired=10000` en `diskpart_script.txt`)
- Las carpetas excluidas en los comandos DISM
- La letra de unidad asignada (cambiar `R` en los scripts)

## 📝 Licencia

Este proyecto está disponible para uso libre.

## 👤 Autor

Creado para facilitar la configuración de particiones de recuperación en tablets Windows 8.1.
