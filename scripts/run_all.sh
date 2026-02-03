#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DATA_DIR="$ROOT_DIR/data"
DB="$DATA_DIR/shop.db"

mkdir -p "$DATA_DIR"

echo "[1/3] Create database + schema"
sqlite3 "$DB" < "$ROOT_DIR/scripts/00_create_schema.sql"

echo "[2/3] Seed sample data"
sqlite3 "$DB" < "$ROOT_DIR/scripts/01_seed_data.sql"

echo "[3/3] Run demo queries (with expected-like output)"
sqlite3 -header -column "$DB" < "$ROOT_DIR/scripts/02_demo_queries.sql"

echo "\nDone. Database created at: $DB"
