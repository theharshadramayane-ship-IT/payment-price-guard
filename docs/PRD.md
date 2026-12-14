@'
# PRD — payment-price-guard

## 1. Problem

- Digital payment fraud rose from 260K cases (2021) to 2.8M (2025). 75% of users want an on/off switch for payments.
- Oct 2026 CPI 6.09%, food inflation 8.51%. 83.8% of urban households report higher spending, only 25.6% income growth.

## 2. Solution (2 Modules)

### Module 1 — Digital Payment Security Assistant
- One-click payment kill switch
- Real-time fraud interception (rule engine on Kafka stream)
- Complaint aggregation + template generator + status tracking

### Module 2 — Real-Time Price Comparison (Inflation Hedging)
- Real-time price comparison for onion/garlic/oil/pulses
- Price spike alerts
- Substitute recommendations + real purchasing power calculator

## 3. KPIs

| KPI | Target |
|---|---|
| Fraud decision latency (p99) | < 200 ms |
| Kill switch activation time | < 2 s |
| Price alert CTR | > 15% |
| Crash-free sessions | > 99.5% |

## 4. Non-functional

- Auth: JWT
- Compliance: DPDP (India), RBI payment norms
- Data retention: transactions 180 days, alerts 90 days
- Uptime: 99.9%

## 5. Out of Scope (v1)

- Direct payment initiation
- Loan/credit products
'@ | Set-Content -Path "docs\PRD.md" -Encoding UTF8

# ---------- docs/ARCHITECTURE.md ----------
@'
# Architecture — payment-price-guard

## High-Level
Flutter App ──HTTPS──► Go/Gin API ──► PostgreSQL
│ │
│ ├──► Redis (hot state, blacklist, kill-switch flags)
│ └──► Kafka producer (events)
│
Kafka ──► Go consumers ──► rule engine (fraud / price alerts) ──► DB + push


## Components

| Component | Responsibility |
|---|---|
| api (Go/Gin) | REST API, JWT auth, kill switch, complaint CRUD, price queries |
| fraud-consumer | Consumes `transaction-events`, runs rules, creates alerts |
| price-consumer | Consumes `price-feed`, normalizes, snapshots to Postgres, hot cache in Redis |
| alert-service | Push notifications (FCM/APNs) via Kafka topic |
| PostgreSQL | System of record |
| Redis | Kill-switch flags, blacklists, hot price cache, rate limits |
| Kafka | Event backbone |

## Kafka Topics (draft)

| Topic | Key | Retention |
|---|---|---|
| transaction-events | user_id | 7 days |
| price-feed | product_id | 3 days |
| alerts-out | user_id | 3 days |

## Kubernetes

- Namespaces: dev / staging / prod
- Kustomize base + overlays
- HPA on api and consumers
- Secrets via sealed-secrets / external secrets (prod)
'@ | Set-Content -Path "docs\ARCHITECTURE.md" -Encoding UTF8