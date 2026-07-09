# 💎 Luxury Retail Analytics · Modern Data Stack

> End-to-end **ELT pipeline** for a luxury jewelry retail case (high jewelry, diamonds & Paraíba tourmalines): API ingestion → PostgreSQL → **dbt** star-schema transformations → BI dashboard, fully containerized with **Docker Compose**.

![Python](https://img.shields.io/badge/Python-3.11-3776AB?logo=python&logoColor=white)
![dbt](https://img.shields.io/badge/dbt-Transformations-FF694B?logo=dbt&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-Warehouse-4169E1?logo=postgresql&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-Compose-2496ED?logo=docker&logoColor=white)
![Metabase](https://img.shields.io/badge/Metabase-BI-509EE3?logo=metabase&logoColor=white)

---

## 🗺️ Architecture

```
JSON API (simulated) ──► ingestor_api.py ──► PostgreSQL (raw)
                                                  │
                                          dbt run │  staging ─► marts
                                                  ▼
                                        fct_ventas_usuarios (star schema)
                                                  │
                                                  ▼
                                          Metabase dashboard
```

| Layer | What happens | Where |
|-------|--------------|-------|
| **Ingestion** | Python script consumes a JSON API endpoint and loads raw transactions | `ingestor_api.py` |
| **Staging** | Cleaning and typing of raw sales & users | `dbt/models/staging/` |
| **Marts** | Star-schema fact table enriched via relational joins | `dbt/models/marts/fct_ventas_usuarios.sql` |
| **BI** | Revenue by product category, per-boutique performance (Madrid · Marbella · Mallorca), VIP customer ticket analysis | Metabase |

---

## ▶️ How to run

```bash
# 1 · Start the environment (PostgreSQL + Metabase)
docker compose up -d

# 2 · Ingest data from the simulated API
docker run --rm -i --network=proyecto_default -v ~/proyecto:/app -w /app \
  python:3.11-slim sh -c "pip install psycopg2-binary --quiet && python ingestor_api.py"

# 3 · Run the dbt transformations
docker compose run --rm dbt run --profiles-dir /usr/app/dbt
```

Copy `.env.example` to `.env` and set your own local credentials before starting.

---

## 👤 Author

**Thaís Brandão** — Data Engineering & AI · [GitHub](https://github.com/thaisbrandao)
