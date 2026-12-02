alter session set container=FREEPDB1;

Prompt Creating user practicalplsql
create user if not exists practicalplsql identified by oracle;
alter user practicalplsql quota unlimited on users;
grant connect, db_developer_role to practicalplsql;

grant select on sys.v_$session to practicalplsql;
grant select on sys.v_$sql_plan to practicalplsql;
grant select on sys.v_$sql to practicalplsql;
grant select on sys.v_$sesstat to practicalplsql;
grant select on sys.v_$statname to practicalplsql;
grant select on sys.v_$sql_plan_statistics_all to practicalplsql;


grant create domain to practicalplsql;
grant create assertion to practicalplsql;
grant create mining model to practicalplsql;
