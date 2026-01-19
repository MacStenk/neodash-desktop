# NeoDash Desktop

Neo4j Dashboard Builder als native Desktop-App (Tauri).

## Features

- Alle NeoDash Extensions aktiviert:
  - Advanced Visualizations (Sankey, Sunburst, Treemap, Gauge, Radar, Area Map)
  - Rule-Based Styling
  - Report Actions
  - Text2Cypher (Natural Language Queries)
  - Forms
  - Access Control Management

- Verbindet sich mit:
  - Lokalen Neo4j Instanzen (`bolt://localhost:7687`)
  - Remote Neo4j auf Railway, Aura, etc. (`bolt://host:port`)
  - Kein Mixed-Content-Problem wie im Browser

## Voraussetzungen

- Node.js 18+
- Yarn
- Rust (fuer Tauri)

### Rust installieren (falls nicht vorhanden)

```bash
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
```

## Installation

```bash
cd neodash-desktop
yarn install
```

## Entwicklung

Dev-Server mit Hot-Reload:

```bash
yarn tauri:dev
```

## Build

Produktions-Build erstellen:

```bash
yarn tauri:build
```

Die App liegt dann in `src-tauri/target/release/bundle/`.

## Konfiguration

### Fenster

Einstellungen in `src-tauri/tauri.conf.json`:

- Breite: 1400px
- Hoehe: 900px
- Minimum: 1024x768
- Resizable: ja

### Extensions

Alle Extensions sind standardmaessig aktiviert. Konfiguration in:
`src/extensions/ExtensionConfig.tsx`

### Default Connection (optional)

Bearbeite `public/config.json` fuer Standalone-Modus mit fester Verbindung.

## Verbindungen

### Lokal

```
Protocol: bolt
Host: localhost
Port: 7687
```

### Railway (ohne TLS)

```
Protocol: bolt
Host: yamanote.proxy.rlwy.net
Port: 36570
```

### Neo4j Aura (mit TLS)

```
Protocol: neo4j+s
Host: xxx.databases.neo4j.io
Port: 7687
```

## Lizenz

Apache-2.0
