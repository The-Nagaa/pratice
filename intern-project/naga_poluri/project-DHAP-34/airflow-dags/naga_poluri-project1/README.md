# Airflow DAG Configuration - Naga Poluri Project 1

## Overview
This directory contains the Docker Compose setup and Airflow configuration for the Naga Poluri data pipeline project.

## Project Structure
```
naga_poluri-project1/
├── dags/                    # Airflow DAG definitions
├── logs/                    # Pipeline execution logs
├── plugins/                 # Custom Airflow operators and hooks
├── config/                  # Configuration files
├── docker-compose.yml       # Docker container orchestration
├── Dockerfile               # Custom Airflow image
├── .env.example             # Environment variables template
├── requirements.txt         # Python dependencies
└── README.md               # This file
```

## Prerequisites
- Docker (version 20.10+)
- Docker Compose (version 1.29+)
- 4GB+ RAM available
- 10GB+ free disk space

## Quick Start

### 1. Clone Repository
```bash
git clone https://github.com/The-Nagaa/airflow-dag-configs.git
cd airflow-dag-configs/intern-project/naga_poluri/project-DHAP-34/airflow-dags/naga_poluri-project1
```

### 2. Configure Environment
```bash
cp .env.example .env
# Edit .env if needed for custom configuration
```

### 3. Build and Start Containers
```bash
docker compose up -d
```

### 4. Initialize Airflow Database
```bash
docker compose exec airflow-webserver airflow db upgrade
```

### 5. Access Airflow UI
- URL: http://localhost:8080
- Username: admin
- Password: airflow

## Services

### PostgreSQL (5432)
- Database for Airflow metadata and data warehouse
- Default credentials: airflow/airflow
- Database: airflow

### Redis (6379)
- Message broker for Celery
- Used for task queue management

### Airflow Webserver (8080)
- Web UI for DAG management and monitoring
- Access at http://localhost:8080

### Airflow Scheduler
- Schedules and triggers DAGs
- Monitors DAG execution

### Airflow Worker (Celery)
- Executes scheduled tasks
- Horizontal scalability supported

## Common Commands

### View logs
```bash
docker compose logs -f airflow-webserver
docker compose logs -f airflow-scheduler
docker compose logs -f airflow-worker
```

### Stop services
```bash
docker compose down
```

### Restart services
```bash
docker compose restart
```

### Check service health
```bash
docker compose ps
```

### Execute Airflow CLI
```bash
docker compose exec airflow-webserver airflow [command]
```

## DAGs
All DAGs are loaded from the `dags/` directory. Place your Python DAG files here.

Current DAGs:
- `customer_care_emails_ingest` - Extracts and ingests customer care emails

## Logs
Execution logs are stored in the `logs/` directory. Each DAG run creates timestamped log files for troubleshooting.

## Customization

### Add Python Dependencies
1. Add package to `requirements.txt`
2. Rebuild Docker image: `docker compose build`
3. Restart containers: `docker compose up -d`

### Add Custom Operators
Place custom operator code in `plugins/` directory.

### Configure Airflow Settings
Edit environment variables in `.env` file for:
- Database connections
- Executor settings
- Logging levels
- Email notifications

## Troubleshooting

### Containers won't start
```bash
docker compose logs  # Check error messages
docker compose down -v  # Clean up and retry
```

### Airflow UI not responsive
```bash
docker compose restart airflow-webserver
```

### DAGs not appearing
```bash
docker compose exec airflow-webserver airflow dags list
docker compose exec airflow-webserver airflow dags trigger -e 2026-03-20 customer_care_emails_ingest
```

### Database connection errors
- Verify PostgreSQL is running: `docker compose ps postgres`
- Check credentials in `.env` file
- Verify database exists: `docker compose exec postgres psql -U airflow -d airflow`

## Performance Tuning

### Increase Worker Count
```bash
docker compose up -d --scale airflow-worker=3
```

### Monitor Resource Usage
```bash
docker stats
```

## Production Considerations
- Change default credentials in `.env`
- Configure persistent volumes for data
- Set up monitoring and alerts
- Implement backup strategies
- Use secrets management for sensitive data

---
**Author:** Naga Poluri  
**Version:** 1.0.0  
**Last Updated:** March 2026  
**Status:** Development
