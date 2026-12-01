# practical-plsql-demo

## copilot: Oracle Database 26 (gvenzl always-free container)

`docker compose up -d` starts `gvenzl/oracle-free` using `compose.yaml`
(override with `ORACLE_IMAGE`, `ORACLE_PASSWORD`, `APP_USER`, etc.).

- `database/initdb/` – runs once on first creation: creates the demo user and installs sample schema, data and code (`sql/`).
- `database/startdb/` – runs on every startup: checks and reports whether each feature is implemented.

This repository is intended to be deployed as a docker or podman container using always free database

When the database is initialized or started, scripts will run to setup sample schemas with data and code

## repository branch structure

main - primary published branch

release/yyyy working release code

feature/yyyy development feature code

all pull requests should be targeted at the current year feature

feature branch code will be pulled into release on testing and approval

release branch code will be pulled into main on publication

## repository file structure


/agents
     methodology.md
     guidelines.md
     /skills

          
/projects
    /practical-base
        readme.md
        compose.yaml primary compose file compatible with docker and podman
        compose-dock.yaml docker specific compose file
        compose-pod.yaml podman specific compose file
        shell-dock.sh docker specific script to open interactive session
        shell-pod.sh podman specific scrpt to open interactive session
          /setup
               01-setup-base.sql
               /base
                    .setup.sql
                    create-user-devgym.sql
                    create-user-practicalplsql.sql
                    create-user-dev_vector.sql

          /startup 
               01-startup-base.sql
               /base
                    .startup.sql

  
     /practical-[topic-area]
          /setup
               02n-setup-[topic-area]
               /[topic-area]
                    .setup.sql
          /startup
               02n-startup-[topic-area]
               /[topic-area]
                    .startup.sql

/scripts

     /base
          /setup
               /base
          /startup
               /base
          /tests
          /docs

     /[topic-area]
          /setup
               /[topic-area]
          /startup
               /[topic-area]
          /tests
          /docs
     

/help-setup
     /virtualbox-
          /host-drive-sharing
     /docker-compose
     /podmad-compose
