alter session set container=FREEPDB1;

Prompt Creating user dev_vector
create user if not exists dev_vector identified by oracle;
alter user dev_vector quota unlimited on users;
grant connect, db_developer_role to dev_vector;

grant select on sys.v_$session to dev_vector;
grant select on sys.v_$sql_plan to dev_vector;
grant select on sys.v_$sql to dev_vector;
grant select on sys.v_$sesstat to dev_vector;
grant select on sys.v_$statname to dev_vector;
grant select on sys.v_$sql_plan_statistics_all to dev_vector;


grant create domain to dev_vector;
grant create assertion to dev_vector;
grant create mining model to dev_vector;
