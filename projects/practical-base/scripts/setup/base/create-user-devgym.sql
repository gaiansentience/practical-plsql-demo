alter session set container=FREEPDB1;

Prompt Creating user devgym
create user if not exists devgym identified by oracle;
alter user devgym quota unlimited on users;
grant connect, db_developer_role to devgym;

grant select on sys.v_$session to devgym;
grant select on sys.v_$sql_plan to devgym;
grant select on sys.v_$sql to devgym;
grant select on sys.v_$sesstat to devgym;
grant select on sys.v_$statname to devgym;
grant select on sys.v_$sql_plan_statistics_all to devgym;


grant create domain to devgym;
grant create assertion to devgym;
grant create mining model to devgym;
