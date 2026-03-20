# Customer Care Emails Extraction - Manifest

## Project Overview
This module handles extraction and ingestion of customer care emails into a data warehouse.

## Components

### Configuration Files
- `config/schema_expected.yaml` - Expected schema definition for incoming data
- `config/create_table.sql` - SQL script to create destination table

### Sample Data
- `sample_data/customer_care_emails.csv` - Sample dataset for testing

### DAGs
- `dags/customer_care_emails_ingest.py` - Airflow DAG for data ingestion

### Logs
- `logs/` - Directory for execution logs and debugging

## Environment Setup
Copy `.env.sample` to `.env` and configure required variables.

## Running the Pipeline
1. Ensure Docker containers are running
2. Trigger the DAG via Airflow UI or API
3. Monitor execution in logs/

## Data Lineage
Customer Care Emails → Validation → Transformation → Data Warehouse

---
**Author:** Naga Poluri  
**Status:** Development  
**Last Updated:** March 2026
