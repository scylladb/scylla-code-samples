# Migrating to ScyllaDB lab

Files for the ScyllaDB University lab *Migrating to ScyllaDB Lab* (course *Migrating to ScyllaDB*).

The lab runs two migrations locally with the [ScyllaDB Migrator](https://migrator.docs.scylladb.com/):

1. Cassandra → ScyllaDB (CQL), keeping WRITETIME and TTL, then checking the result with the Validator.
2. DynamoDB Local → ScyllaDB Alternator.

## Contents

| Path | What it is |
|---|---|
| `docker-compose.yml` | Cassandra 4.1, DynamoDB Local, ScyllaDB 2026.2 (CQL + Alternator on port 8001), a Spark 4.0 master and worker (official `apache/spark` image), and an `aws` CLI service (profile `tools`) |
| `cql/cassandra-data.cql` | Source keyspace, table and data for Cassandra |
| `cql/scylla-schema.cql` | Target schema for ScyllaDB |
| `dynamodb/items.json` | Items for the DynamoDB `Trips` table |
| `spark-data/` | Mounted as `/app` in the Spark master: Migrator configs; the downloaded jar and savepoints go here too |

## Quick start

```
wget https://github.com/scylladb/scylla-migrator/releases/download/v2.1.6/scylla-migrator-assembly.jar --directory-prefix=spark-data
docker compose up -d
docker compose exec cassandra cqlsh -f /cql/cassandra-data.cql
docker compose exec scylla cqlsh -f /cql/scylla-schema.cql
docker compose exec spark-master /opt/spark/bin/spark-submit --class com.scylladb.migrator.Migrator \
  --master spark://spark-master:7077 --conf spark.driver.host=spark-master \
  --conf spark.scylla.config=/app/cassandra-to-scylla.yaml /app/scylla-migrator-assembly.jar
```

Follow the lesson for the full steps, including validation and the DynamoDB part. Clean up with `docker compose down -v`.

Needs Docker with Docker Compose and about 6 GB of free memory.
