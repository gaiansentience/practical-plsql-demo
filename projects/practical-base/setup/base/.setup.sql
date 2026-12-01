WHENEVER SQLERROR EXIT FAILURE
@/container-entrypoint-initdb.d/base/create-user-practicalplsql.sql
CONNECT practicalplsql/practicalplsql@//localhost:1521/FREEPDB1
@/container-entrypoint-initdb.d/base/tables.sql
@/container-entrypoint-initdb.d/base/data.sql
@/container-entrypoint-initdb.d/base/code.sql
