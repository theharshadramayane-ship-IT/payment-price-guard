# payment-price-guard

Monorepo for two modules:

1. **Digital Payment Security Assistant** â€” Kill Switch + Fraud Interception + Complaint Aggregation
2. **Real-Time Price Comparison for Everyday Consumables** â€” Inflation Hedging

## Tech Stack

| Layer | Tech |
|---|---|
| Frontend | Flutter (mobile) |
| Backend | Go (Gin) |
| Database | PostgreSQL + Redis + Kafka |
| Infra | Kubernetes |
| CI/CD | GitHub Actions |

## Repo Structure
.github/ CI workflows, PR/issue templates
contracts/ OpenAPI + Kafka event schemas (single source of truth)
backend/ Go/Gin API, consumers, migrations
mobile/ Flutter app
infra/ Kubernetes manifests (base + overlays)
docs/ PRD, architecture, API notes

# Development Flow

Contract-first, vertical slices, parallel FE/BE, PR + squash merge to `main`.

## Getting Started

See `docs/ARCHITECTURE.md` and `docs/PRD.md`.
'@ | Set-Content -Path "README.md" -Encoding UTF8
