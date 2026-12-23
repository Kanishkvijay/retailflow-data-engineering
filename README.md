
# RetailFlow - E-Commerce Data Engineering Platform

An end-to-end data engineering project designed to
simulate a scalable e-commerce data platform.

## Technology Stack

- Python
- PostgreSQL
- Docker
- Apache Spark (upcoming)
- Apache Kafka (upcoming)
- Delta Lake (upcoming)
- Apache Airflow (upcoming)
- dbt (upcoming)

## Current Implementation

### Day 1
- Configured Docker environment.
- Deployed PostgreSQL using Docker Compose.
- Designed relational e-commerce schema.
- Established Python-PostgreSQL connectivity.
- Inserted sample e-commerce records.

## Architecture

PostgreSQL -> Python Ingestion -> Bronze -> Silver -> Gold

## Project Objectives

- Batch and incremental data ingestion.
- Real-time streaming.
- Distributed data processing.
- Lakehouse architecture.
- Data quality and monitoring.
- Pipeline orchestration.
- Performance optimization.

## Running Locally

Start PostgreSQL:

docker compose up -d

Stop PostgreSQL:

docker compose stop
