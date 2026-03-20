# Customer Care Emails Extraction Module

## Overview
This module extracts and ingests customer care email data into the data warehouse using Apache Airflow.

## Directory Structure
```
customer_care_emails/
├── config/              # Configuration files (schemas, SQL)
├── sample_data/         # Sample datasets for testing
├── dags/                # Airflow DAG definitions
├── logs/                # Execution logs
├── .env.sample          # Environment variables template
├── README.md            # This file
└── MANIFEST.md          # Project manifest
```

## Prerequisites
- Python 3.9+
- Docker & Docker Compose
- Apache Airflow
- PostgreSQL (or compatible database)

## Setup Instructions

1. **Clone the repository:**
   ```bash
   git clone https://github.com/The-Nagaa/airflow-dag-configs.git
   cd airflow-dag-configs
   ```

2. **Configure environment:**
   ```bash
   cp extraction/customer_care_emails/.env.sample extraction/customer_care_emails/.env
   # Edit .env with your database credentials
   ```

3. **Start Airflow services:**
   ```bash
   cd airflow-dags/naga_poluri-project1
   docker compose up -d
   ```

4. **Access Airflow UI:**
   - Open http://localhost:8080
   - Default credentials: admin/airflow

## Data Schema
Expected input CSV columns:
- `email_id` - Unique identifier
- `customer_id` - Customer reference
- `email_subject` - Subject line
- `email_body` - Message content
- `received_date` - Receipt timestamp
- `sender_email` - Sender address

## Running the DAG
1. Navigate to Airflow UI
2. Find `customer_care_emails_ingest` DAG
3. Toggle DAG to ON
4. Click "Trigger DAG" button
5. Monitor execution in logs

## Troubleshooting
- **Database connection issues:** Check `.env` configuration
- **DAG not visible:** Restart Airflow scheduler and webserver
- **Data validation errors:** Review `logs/` directory for details

---
**Author:** Naga Poluri  
**Version:** 1.0.0  
**Last Updated:** March 2026
