# FinWizard

AI-powered financial analysis platform that detects speculation, measures manipulation risk and delivers explainable, multi-layer market intelligence.

> **Status:** early stage — authentication, API skeleton and the mobile app shell are in place; data ingestion and the analytics layer are in progress.

## Features

- 🔐 Email/password and Google sign-in with JWT authentication
- 📱 Flutter mobile app (Android, iOS, web) with Turkish and English UI
- ⚡ FastAPI backend with health checks, ready for Docker deployment
- 📊 Planned analytics: market data ingestion (yfinance), anomaly and manipulation-risk models (scikit-learn, statsmodels) and sentiment signals

## Tech Stack

| Layer | Technologies |
|-------|--------------|
| Backend | Python, FastAPI, SQLAlchemy, PostgreSQL (asyncpg), Alembic, JWT |
| Analytics | pandas, NumPy, scikit-learn, statsmodels, yfinance |
| Mobile | Flutter, Dart, Provider, Google Sign-In |
| DevOps | Docker |

## Project Structure

```
backend/   FastAPI service (auth, config, database)
mobile/    Flutter application
Dockerfile Container image for the backend
```

## Getting Started

### Backend

```bash
cd backend
pip install -r requirements.txt
uvicorn app.main:app --reload --port 8000
```

Or with Docker:

```bash
docker build -t finwizard-api .
docker run -p 8000:8000 finwizard-api
```

API endpoints: `POST /auth/register`, `POST /auth/login`, `POST /auth/google`, `GET /health`.

### Mobile

```bash
cd mobile
flutter pub get
flutter run
```

## Roadmap

- [x] Backend skeleton and authentication
- [x] Mobile app with login, register and Google auth (TR/EN)
- [ ] Market data ingestion and scheduling
- [ ] Speculation and manipulation-risk scoring
- [ ] Explainable insights dashboard
