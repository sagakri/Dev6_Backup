# Database Backup (`hackathon_db`)

Full PostgreSQL 16 backup of the `hackathon_db` database (schema `hackathon`, 16 tables) plus the H2 database file in `data/hackathon.mv.db`.

## Files

- `hackathon_db.backup` — PostgreSQL custom-format dump (`pg_dump -Fc --no-owner --no-privileges`)
- `hackathon_db_full.sql` — Full plain-SQL dump including `DROP/CREATE DATABASE hackathon_db` (`psql -f`)
- `hackathon_schema_and_data.sql` — Schema `hackathon` and all data (`--clean --if-exists -n hackathon`), suitable for restoring into an existing database (e.g. PostgreSQL or Supabase)

## Restore Commands

### Option 1: Restore full database from SQL (`psql`)
```bash
psql -h localhost -p 5434 -U postgres -f database/hackathon_db_full.sql
```

### Option 2: Restore into an existing database (`psql`)
```bash
psql -h localhost -p 5434 -U postgres -d hackathon_db -f database/hackathon_schema_and_data.sql
```

### Option 3: Restore from custom archive (`pg_restore`)
```bash
createdb -h localhost -p 5434 -U postgres hackathon_db
pg_restore -h localhost -p 5434 -U postgres -d hackathon_db --no-owner --no-privileges database/hackathon_db.backup
```
