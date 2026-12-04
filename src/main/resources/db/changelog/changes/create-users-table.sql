-- liquibase formatted sql
-- changeset pjanik:create-users-table splitStatements:true endDelimiter:;
create table users (
                       is_deleted bit not null,
                       email varchar(255) unique not null,
                       id bigint not null auto_increment,
                       password varchar(255) not null,
                       first_name varchar(255) not null,
                       last_name varchar(255) not null,
                       shipping_address varchar(255) not null,
                       primary key (id)
);
-- rollback DROP TABLE users;