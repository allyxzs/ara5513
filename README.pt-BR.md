# 🌊 ARA 5513 · Guia · Represas e Reservatórios

[![CI](https://github.com/allyxzs/ara5513/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5513/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5513/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5513/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5513/)

## Sobre
Agent local-first e trilíngue para **Represas e Reservatórios** no papel de **Guia**. Registre momentos e monte a retrospectiva.

- 🌊 Metas de represas e reservatórios
- 🌊 Kit de represas e reservatórios
- 🌊 Calendário de represas e reservatórios
- 🌊 Favoritos de represas e reservatórios

## Print
![ARA 5513 screenshot](docs/screenshot.png)

## Demonstração
![ARA 5513 demo](docs/demo.gif)

## Como usar
Abra a página ao vivo, escolha English, Português ou Español (a escolha fica salva) e use as ferramentas da página. Suas entradas são salvas automaticamente neste navegador.

## Privacidade e limites
Tudo roda localmente: os dados ficam no seu navegador (localStorage), sem contas e sem rastreamento. Ferramenta educativa: orientações gerais, sem substituir órgãos oficiais e profissionais.

## Desenvolvimento
Crystal is the primary language: the tested core lives in `src/ara5513.cr` with specs in `spec/ara5513_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
