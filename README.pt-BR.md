# Design Atlas · ARA 4999

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

[![CI](https://github.com/allyxzs/ara4999/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara4999/actions/workflows/ci.yml)

<img src="assets/logo.svg" width="84" align="right" alt="Design Atlas logo">

**Hub ara4999 Design Atlas: catálogo trilíngue dos 99 agents da família 49xx com busca e filtros por tema e papel.** Crystal, local-first, trilingual (EN/PT/ES).

## O que faz

Hub ara4999 Design Atlas: catálogo trilíngue dos 99 agents da família 49xx com busca e filtros por tema e papel. A demo é offline e determinística: mesma entrada, mesma saída, sempre.

- Busque por número, nome, tema ou papel em qualquer dos três idiomas; os filtros combinam com a busca de texto.
- 20 temas x 5 papéis (Planejador, Organizador, Cronista, Guia, Curador), 99 agents ara4900-ara4998 mais este hub.
- Progresso é informação, não pressão: uma semana de oficina mais lenta é dado para o plano, e o tempo de cura e o descanso de mãos e olhos vêm antes da pressa para a entrega.
- Tudo fica neste aparelho: exporte um backup JSON local sob seu controle; nada sobre sua casa, suas plantas, suas fotos da casa ou você é enviado a lugar nenhum.

![Screenshot](assets/print.png)

## Como rodar

Você precisa de [Crystal](https://crystal-lang.org/install/) 1.10+ (sem shards, só stdlib).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Depois abra <http://127.0.0.1:49990> — EN por padrão, PT/ES no seletor (preferência salva).

## Exemplo real (demo determinística)

Entradas (veja `exemplo/entrada.json`):

- **Agents no catálogo** = `99.0`
- **Agents catalogados** = `99.0`
- **Agents revisados por passada** = `20.0`
- **Passadas de revisão planejadas** = `5.0`

Saídas:

- **Agents ainda por catalogar**: `0.0`
- **Necessário por passada**: `0.0`
- **Projeção de catalogados**: `99.0`
- **Percentual catalogado (%)**: `100.0`

```console
$ ./bin/ara4999 demo
Design Atlas
{"agent": "ara4999", "name": "Design Atlas", "inputs": [99.0, 99.0, 20.0, 5.0], "result": [0.0, 0.0, 99.0, 100.0]}
$ ./bin/ara4999 calculate 99.0 99.0 20.0 5.0 1
```

![Número principal por ritmo](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | Interface web trilíngue |
| `GET /api/health` | `{"ok":true,"agent":"ara4999","port":49990}` |
| `GET /api/demo` | Demo determinística em JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Arquitetura

Programa Crystal único: núcleo de cálculo puro, CLI e `HTTP::Server` da stdlib ligado só em `127.0.0.1`. A página trilíngue (EN padrão, PT, ES, preferência salva em `localStorage`) vai embutida no binário; a mesma fórmula roda no navegador, na CLI e em `POST /api/calculate`, e os specs prendem os três aos mesmos números.

## Privacidade

Local e privado: sem conta, sem nuvem, sem telemetria, sem requisições externas. Suas plantas e fotos da casa nunca saem desta máquina; exportar e importar são arquivos JSON locais sob seu controle.

## Limites honestos

Ferramenta educativa e local: sem contas, sem rastreamento, nada sai deste aparelho, e plantas e fotos da casa ficam só neste aparelho. Respeite direitos autorais de design; use plantas comerciais sob a licença delas. Estrutura, elétrica e gás são trabalho de profissionais habilitados. 20 temas x 5 papéis (Planejador, Organizador, Cronista, Guia, Curador), 99 agents ara4900-ara4998 mais este hub.

## Testes

`make check` roda `crystal tool format --check`, `crystal spec` (matemática do núcleo com caso conferido à mão, fator de ritmo, validação, limites educativos nos três idiomas, export/import local, página trilíngue, exemplo de acessibilidade - link de pular, foco visível, aria-live, movimento reduzido, texto alternativo - READMEs ligados, gráfico determinístico), a demo, diff do gráfico e build limpo.

## Licença

MIT © 2026 allyxzs. Parte da família ARA (49xx · Design, Objetos & Interiores).
