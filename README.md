# SDKWork Mahjong
repository-kind: application

SDKWork mahjong (麻将) application root. Provides match, room, and leaderboard capabilities aligned with `../sdkwork-specs`.

## Active layout

| Path | Purpose |
| --- | --- |
| `apis/` | HTTP API contracts (open/app/backend) |
| `apps/sdkwork-mahjong-pc/` | PC browser/desktop React application root |
| `crates/` | Rust services, repositories, API server |
| `database/` | `sdkwork-database` lifecycle assets (`moduleId=mahjong`, prefix `mj_`) |
| `sdks/` | SDK families and route manifests |
| `scripts/`, `tools/` | Verification, generation, and command dispatch |
| `deployments/` | Deployment descriptors and packaging handoff |
| `configs/` | Safe runtime config templates |

## Framework integration

- **HTTP**: `sdkwork-web-framework` via `crates/sdkwork-api-mahjong-standalone-gateway`
- **Database**: `sdkwork-database` via `crates/sdkwork-mahjong-database-host` and `database/`
- **Utils**: `@sdkwork/utils` (TypeScript), `sdkwork-utils-rust` (Rust)
- **Discovery**: not integrated (no RPC services yet; add when split-service RPC is required)

## Commands

```bash
pnpm install
pnpm dev
pnpm verify
pnpm api:materialize
pnpm db:validate
```

See `AGENTS.md` and `../sdkwork-specs/README.md` for standards.

## Documentation Canon

- [docs/README.md](docs/README.md)
- [docs/product/prd/PRD.md](docs/product/prd/PRD.md)
- [docs/architecture/tech/TECH_ARCHITECTURE.md](docs/architecture/tech/TECH_ARCHITECTURE.md)

## Application Roots

- [apps directory index](apps/README.md)

<!-- sdkwork:open-source:start -->
## License

This repository is licensed under `AGPL-3.0-or-later`; see [LICENSE](LICENSE). When a `COMMERCIAL-LICENSE.md` file is present, it governs commercial licensing terms.

SDK integration documentation starts at [sdks/README.md](sdks/README.md). Family-level agent guides live at `sdks/<family>/AGENTS.md` with machine-readable capability indexes at `sdks/<family>/sdk-capabilities.json`.
<!-- sdkwork:open-source:end -->
