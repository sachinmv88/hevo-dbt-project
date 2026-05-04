\# Hevo dbt Project



\## Prerequisites

\- Python 3.11+

\- dbt-snowflake

\- Snowflake account

\- Hevo Data account



\## Environment Setup

Set the following environment variables before running:

\- Snowflake credentials are stored in `\~/.dbt/profiles.yml` outside the project



\## How to Run



\### Install dependencies

pip install dbt-snowflake



\### Validate connection

dbt debug



\### Run models

dbt run



\### Run tests

dbt test



\## Pipeline Details

\- Source: PostgreSQL (Docker) via Hevo

\- Destination: Snowflake (HEVO\_DB.RAW\_PUBLIC)

\- Model: customers (materialized table)



\## Project Structure

\- models/customers.sql - Main customers model

\- models/sources.yml - Source definitions

\- models/schema.yml - Tests and documentation

