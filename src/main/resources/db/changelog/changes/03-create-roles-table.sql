-- liquibase formatted sql
-- changeset pjanik:create-roles-table splitStatements:true endDelimiter:;
create table roles (
                       is_deleted bit not null,
                       id bigint not null auto_increment,
                       name varchar(255) not null,
                       primary key (id)
);
-- rollback DROP TABLE roles;