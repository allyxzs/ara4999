# Design Atlas · ARA 4999

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

[![CI](https://github.com/allyxzs/ara4999/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara4999/actions/workflows/ci.yml)

<img src="assets/logo.svg" width="84" align="right" alt="Design Atlas logo">

**Hub ara4999 Design Atlas: catálogo trilingüe de los 99 agentes de la familia 49xx con búsqueda y filtros por tema y rol.** Crystal, local-first, trilingual (EN/PT/ES).

## Qué hace

Hub ara4999 Design Atlas: catálogo trilingüe de los 99 agentes de la familia 49xx con búsqueda y filtros por tema y rol. La demo es offline y determinista: misma entrada, misma salida, siempre.

- Busca por número, nombre, tema o rol en cualquiera de los tres idiomas; los filtros se combinan con la búsqueda de texto.
- 20 temas x 5 roles (Planificador, Organizador, Cronista, Guía, Curador), 99 agentes ara4900-ara4998 más este hub.
- El progreso es información, no presión: una semana de taller más lenta es un dato para el plan, y el tiempo de curado y el descanso de manos y ojos van antes que la prisa por la entrega.
- Todo queda en este dispositivo: exporta una copia JSON local bajo tu control; nada sobre tu casa, tus planos, tus fotos de la casa o ti se envía a ningún lugar.

![Screenshot](assets/print.png)

## Cómo ejecutarlo

Necesitas [Crystal](https://crystal-lang.org/install/) 1.10+ (sin shards, solo stdlib).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Luego abre <http://127.0.0.1:49990> — EN por defecto, PT/ES en el selector (preferencia guardada).

## Ejemplo real (demo determinista)

Entradas (ver `exemplo/entrada.json`):

- **Agentes en el catálogo** = `99.0`
- **Agentes catalogados** = `99.0`
- **Agentes revisados por pasada** = `20.0`
- **Pasadas de revisión planificadas** = `5.0`

Salidas:

- **Agentes aún por catalogar**: `0.0`
- **Necesario por pasada**: `0.0`
- **Proyección de catalogados**: `99.0`
- **Porcentaje catalogado (%)**: `100.0`

```console
$ ./bin/ara4999 demo
Design Atlas
{"agent": "ara4999", "name": "Design Atlas", "inputs": [99.0, 99.0, 20.0, 5.0], "result": [0.0, 0.0, 99.0, 100.0]}
$ ./bin/ara4999 calculate 99.0 99.0 20.0 5.0 1
```

![Cifra principal por ritmo](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | Interfaz web trilingüe |
| `GET /api/health` | `{"ok":true,"agent":"ara4999","port":49990}` |
| `GET /api/demo` | Demo determinista en JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Arquitectura

Programa Crystal único: núcleo de cálculo puro, CLI y `HTTP::Server` de la stdlib ligado solo a `127.0.0.1`. La página trilingüe (EN por defecto, PT, ES, preferencia guardada en `localStorage`) va incrustada en el binario; la misma fórmula corre en el navegador, la CLI y `POST /api/calculate`, y los specs fijan los tres a los mismos números.

## Privacidad

Local y privado: sin cuenta, sin nube, sin telemetría, sin peticiones externas. Tus planos y fotos de la casa nunca salen de esta máquina; exportar e importar son archivos JSON locales bajo tu control.

## Límites honestos

Herramienta educativa y local: sin cuentas, sin rastreo, nada sale de este dispositivo, y los planos y fotos de la casa quedan solo en este dispositivo. Respeta los derechos de diseño; usa planos comerciales bajo su licencia. Estructura, electricidad y gas son trabajo de profesionales habilitados. 20 temas x 5 roles (Planificador, Organizador, Cronista, Guía, Curador), 99 agentes ara4900-ara4998 más este hub.

## Pruebas

`make check` ejecuta `crystal tool format --check`, `crystal spec` (matemática del núcleo con caso verificado a mano, factor de ritmo, validación, límites educativos en los tres idiomas, export/import local, página trilingüe, ejemplo de accesibilidad - enlace de salto, foco visible, aria-live, movimiento reducido, texto alternativo - READMEs enlazados, gráfico determinista), la demo, diff del gráfico y build limpio.

## Licencia

MIT © 2026 allyxzs. Parte de la familia ARA (49xx · Diseño, Objetos e Interiores).
