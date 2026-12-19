# ZBike Gears

[English](README.md) · **Español**

<img src="docs/images/icon.png" width="92" align="right" alt="ZBike Gears">

![macOS 13+](https://img.shields.io/badge/macOS-13%2B-222831) ![Swift](https://img.shields.io/badge/Swift-F05138) ![Bluetooth LE](https://img.shields.io/badge/Bluetooth-LE-1677CB) [![MIT](https://img.shields.io/badge/License-MIT-18795A)](LICENSE) [![0.2.1](https://img.shields.io/badge/Version-0.2.1-315478)](CHANGELOG.md)

**Indicador flotante de marchas para la Zycle ZBike 2.0 en macOS.**

[![macOS](https://img.shields.io/badge/Descargar_para_macOS-Universal-117661?style=for-the-badge&logo=apple&logoColor=white)](https://github.com/Oscar-Abad-Folgueira/zbike-gears/releases/download/v0.2.1/ZBike-Gears-0.2.1-macOS-universal.zip)

[Instrucciones de instalación](#instalación) · [Proyecto](https://oscarabadfolgueira.com/labs/zbike-gears/) · [Cómo leí la marcha por Bluetooth](https://oscarabadfolgueira.com/archivo-tecnico/marchas-zbike-zwift-bluetooth/)

![Indicador en 4 durante una ruta en Zwift en macOS](docs/images/zwift.jpg)

## Por qué creé ZBike Gears

Creé ZBike Gears para saber en qué marcha iba sin salir de la ruta de Zwift ni contar las pulsaciones de los botones. La aplicación lee la marcha directamente de la bicicleta por Bluetooth y la muestra en un pequeño panel sobre Zwift. Sigues cambiando con los botones originales del manillar y Zwift mantiene el control de la resistencia.

Al subir de marcha aparece un triángulo verde ▲ y al bajar, uno naranja ▼. Ambos desaparecen a los dos segundos. Arrastra el panel junto a los datos de la ruta y bloquea su posición para que los clics pasen a Zwift.

<img src="docs/images/shifts.gif" width="154" alt="0 → 1 → 2 → 3 → 2 → 1 → 0">

La captura muestra una sesión real. El GIF reproduce a cámara rápida los cambios registrados en las pruebas.

| Subida | Bajada | Solo número ▲ | Solo número ▼ |
|:---:|:---:|:---:|:---:|
| <img src="docs/images/up.png" width="128" alt="Marcha 3 tras subir"> | <img src="docs/images/down.png" width="128" alt="Marcha 2 tras bajar"> | <img src="docs/images/minimal-up.png" width="128" alt="3 y flecha verde hacia arriba"> | <img src="docs/images/minimal-down.png" width="128" alt="2 y flecha naranja hacia abajo"> |

Las imágenes muestran el panel de la aplicación con lecturas reales de la bicicleta. El modo de solo número tiene el fondo transparente.

## Dónde lo he probado

He probado ZBike Gears en una **ruta libre de Zwift** con mi **Zycle ZBike 2.0** (firmware 4.01), conectada directamente por Bluetooth LE a mi **MacBook Pro con chip M1 Pro y macOS 15.6.1**. Ejecuté Zwift y ZBike Gears en el mismo Mac.

Para comprobar la lectura por Bluetooth, subí tres marchas de una en una, volví a bajarlas y repetí la secuencia. Los 12 cambios coincidieron con los valores registrados y Zwift siguió mostrando la potencia y la cadencia. Entre todas las pruebas verifiqué los índices del 0 al 4. Me queda por comprobar el rango completo de marchas y el funcionamiento con otros simuladores.

### Configuraciones probadas

| Mac | Bicicleta | Aplicación | Resultado |
|---|---|---|---|
| M1 Pro · macOS 15.6.1 | ZBike 2.0 · 4.01 | Zwift · BLE directo | Lectura e indicador en pantalla comprobados |

[Comparte tu configuración o solicita compatibilidad con otra bicicleta](https://github.com/Oscar-Abad-Folgueira/zbike-gears/issues/new?template=compatibility.md)

## Antes de instalar

- **Mac con macOS 13 o posterior.** La versión universal incluye Apple Silicon e Intel. Falta probarla en un Mac Intel.
- **Zycle ZBike 2.0** con el nombre Bluetooth `ZycleBike2`.
- **Conexión Bluetooth LE directa** entre la bicicleta y el mismo Mac que ejecuta Zwift.

Queda por comprobar el funcionamiento con otros modelos, versiones de firmware, modos de entrenamiento, simuladores y conexiones mediante móvil o ANT+. Si el panel desaparece a pantalla completa, prueba Zwift en una ventana.

## Instalación

1. Comprueba tu versión de macOS en **menú Apple → Acerca de este Mac**. Usa el ZIP universal para la versión 0.2.0 o posterior. Las versiones anteriores marcadas como arm64 requieren un chip de Apple.
2. En [Releases](https://github.com/Oscar-Abad-Folgueira/zbike-gears/releases), busca la sección **Assets** y descarga el archivo terminado en `-macOS-universal.zip`. Los archivos **Source code** requieren compilación. Si aún no hay una versión publicada, sigue las instrucciones para [compilar desde el código fuente](#compilar-desde-el-código-fuente).
3. Haz doble clic en el ZIP desde Finder y arrastra **ZBike Gears.app** a **Aplicaciones**.

<details>
<summary>Comprobación opcional de la integridad del ZIP</summary>

Descarga también el archivo `.zip.sha256` de la misma versión. Si ambos archivos están en Descargas, abre Terminal y ejecuta estos comandos para la versión 0.2.1. Cambia el número si usas otra versión.

```sh
cd ~/Downloads
shasum -a 256 -c ZBike-Gears-0.2.1-macOS-universal.zip.sha256
```

El resultado debe indicar `OK`. Si falla, descarta la descarga y revisa la versión antes de volver a intentarlo. Esta comprobación confirma que el ZIP coincide con la suma publicada. No certifica la identidad del desarrollador.

</details>

### Primera apertura

Abre **ZBike Gears** desde Aplicaciones. La aplicación tiene una firma local (*ad hoc*). Carece de un certificado Developer ID y de la notarización de Apple, por lo que macOS puede bloquear la primera apertura.

Si el aviso indica que macOS no puede verificar al desarrollador o comprobar si la aplicación contiene software malicioso, continúa únicamente si confías en la procedencia de la descarga y tienes la seguridad de que nadie la ha modificado.

1. Cierra el aviso tras intentar abrir la aplicación.
2. Ve a **Ajustes del Sistema → Privacidad y seguridad**. Baja hasta **Seguridad** y busca el aviso de **ZBike Gears**.
3. Si aparece **Abrir igualmente** para esta aplicación, pulsa el botón, identifícate si el Mac lo solicita y confirma con **Abrir**. La excepción solo se aplica a ZBike Gears.

Si macOS indica que la aplicación está dañada o ha detectado software malicioso, detente. Mantén activas las protecciones del sistema. Consulta la [guía de Apple en español](https://support.apple.com/es-es/102445).

### Primera ruta

1. Concede acceso a Bluetooth cuando macOS lo solicite. Busca **el icono de plato con dos flechas** en la barra de menús y el panel flotante cerca de la esquina inferior izquierda. La aplicación no tiene icono en el Dock.
2. Conecta la bicicleta directamente a Zwift por Bluetooth en ese Mac. Inicia una ruta libre y pedalea. ZBike Gears busca automáticamente la bicicleta conectada.
3. Sube una marcha, espera unos segundos y vuelve a bajarla. Comprueba que el número vuelve al valor inicial y que Zwift sigue recibiendo datos.

**Si Zwift pierde la conexión o la resistencia cambia de forma inesperada, selecciona de inmediato ZBike Gears → Quit ZBike Gears.** Ocultar el panel mantiene activa la conexión Bluetooth.

## Menú y ajustes

<img src="docs/images/menu.png" width="234" alt="Menú de ZBike Gears en vista previa con opciones de conexión, posición, tamaño y opacidad">

Pulsa **el icono de plato con dos flechas** para ver el estado de la conexión. La captura muestra el modo de vista previa. La interfaz está en inglés y la tabla conserva los nombres que verás en el Mac.

| Opción | Función |
|---|---|
| Connect to Bike | Inicia la conexión Bluetooth desde la vista previa. Solo aparece en ese modo. |
| Hide Overlay / Show Overlay | Oculta o muestra el indicador sin cerrar la aplicación. |
| Lock Position · Click Through | Fija el panel y deja pasar los clics a la aplicación situada debajo. Desactívala para volver a moverlo. |
| Reset Position | Devuelve el indicador a la esquina inicial. |
| Number Only | Oculta el fondo y el título cuando se reciben datos. |
| Start at 1 (+1) | Suma uno al índice mostrado para que la posición más baja aparezca como 1. |
| Size | Permite elegir un tamaño del 75 %, 100 % o 150 %. |
| Background | Ajusta la opacidad al 50 %, 80 % o 100 %. Desactiva Number Only para ver esta opción. |
| Launch at Login | Abre la app al iniciar sesión. Desactivado por defecto. Mueve la app a Aplicaciones antes de activarlo. Si requiere autorización, pulsa Approve in System Settings. |
| Quit ZBike Gears | Finaliza la conexión local y cierra la aplicación. |

El Mac recuerda la posición, el bloqueo, la numeración, el aspecto y el tamaño. Para desinstalar la aplicación, desactiva Launch at Login, ciérrala y arrástrala a la Papelera.

## Preguntas frecuentes

**¿Necesito un complemento para Zwift?** No. Las dos aplicaciones usan la conexión Bluetooth del Mac. ZBike Gears no te pide tu cuenta de Zwift.

**¿Por qué empieza en 0?** Es el índice más bajo observado. Activa Start at 1 (+1) para cambiar únicamente la numeración visible.

**¿Funciona con otros simuladores?** Solo se ha probado con Zwift. La bici debe estar conectada directamente al Mac y enviar paquetes compatibles.

**¿Modifica la resistencia?** No. La app solo se suscribe a las notificaciones de marcha.

## Solución de problemas

| Mensaje o problema | Qué hacer |
|---|---|
| NO DATA | Consulta el estado en el menú de ZBike Gears y pedalea en una ruta libre. El indicador borra el valor tras unos 8–11 segundos sin datos recientes. |
| Waiting for ZycleBike2 | Comprueba que Zwift se conecta directamente por Bluetooth a la bicicleta en este Mac. |
| Bluetooth permission required | Revisa Ajustes del Sistema → Privacidad y seguridad → Bluetooth y vuelve a abrir la aplicación. |
| Disconnected | Reconecta la bicicleta en Zwift. Cierra ZBike Gears y ábrela de nuevo. |
| Unsupported packet or mode | Vuelve a una ruta libre. Si persiste, incluye el modelo y el firmware al comunicar el problema. |
| No aparece el indicador | Selecciona Show Overlay si está disponible y luego Reset Position. Prueba Zwift en una ventana. |

## Cómo funciona

ZBike Gears usa CoreBluetooth para localizar la bicicleta conectada y recibir notificaciones. Cada paquete compatible contiene el índice seleccionado, lo que permite leer la posición actual aunque abras la aplicación a mitad de una ruta. Zwift conserva el control de la resistencia. ZBike Gears no envía órdenes a la bicicleta, no requiere una cuenta ni guarda el historial de tus sesiones.

Se han verificado los índices del 0 al 4. Aún se desconocen el índice máximo y su correspondencia con la numeración oficial. Consulta los [detalles técnicos de Bluetooth y las pruebas en inglés](docs/bluetooth.md).

## Compilar desde el código fuente

Si necesitas las herramientas de línea de comandos de Xcode, instálalas con `xcode-select --install`. El proyecto usa Swift, AppKit y CoreBluetooth. No requiere paquetes de terceros.

```sh
git clone https://github.com/Oscar-Abad-Folgueira/zbike-gears.git
cd zbike-gears
sh build.sh
open "dist/ZBike Gears.app"
```

El script compila para ambas arquitecturas. Para colocar el panel sin acceder a Bluetooth, cierra la aplicación y abre la vista previa desde la carpeta del proyecto.

```sh
open "dist/ZBike Gears.app" --args --preview
```

Consulta la [guía de pruebas y empaquetado en inglés](docs/development.md) para verificar la compilación o preparar una versión.

## Proyectos relacionados

[KickrGears](https://github.com/booxdk/KickrGears), un indicador de marchas para la Wahoo KICKR BIKE en macOS, me inspiró a crear una herramienta similar para mi Zycle ZBike 2.0.

## Ayuda y licencia

Al [comunicar una incidencia](https://github.com/Oscar-Abad-Folgueira/zbike-gears/issues), indica la versión de macOS, el firmware de la bici, el modo de entrenamiento, el tipo de conexión y el estado que muestra ZBike Gears. Elimina los datos de cuenta y los identificadores de dispositivos de las imágenes. Mantén privadas las capturas de tráfico Bluetooth.

[Licencia MIT](LICENSE). Proyecto independiente de Oscar Abad Folgueira, sin afiliación con Zycle ni Zwift.

[Cómo colaborar](CONTRIBUTING.md) · [Historial de cambios](CHANGELOG.md) (en inglés)
