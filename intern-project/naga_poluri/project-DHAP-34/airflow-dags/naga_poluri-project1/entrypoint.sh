#!/bin/bash

set -e

export AIRFLOW_HOME=${AIRFLOW_HOME:-/opt/airflow}

# Create directories if they don't exist
mkdir -p $AIRFLOW_HOME/dags
mkdir -p $AIRFLOW_HOME/logs
mkdir -p $AIRFLOW_HOME/plugins
mkdir -p $AIRFLOW_HOME/config

# Wait for database to be ready
echo "Waiting for PostgreSQL..."
while ! nc -z ${AIRFLOW__CORE__SQL_ALCHEMY_CONN#*@} 2>/dev/null; do
  sleep 1
done
echo "PostgreSQL is ready"

# Run database migrations
if [ "$1" = "webserver" ]; then
  echo "Running database upgrade..."
  airflow db upgrade
fi

# Execute the command
exec "$@"
