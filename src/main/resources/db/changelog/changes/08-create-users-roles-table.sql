-- liquibase formatted sql
-- changeset pjanik:create-users-roles-table splitStatements:true endDelimiter:;
create table users_roles (
                             user_id bigint not null,
                             role_id bigint not null,
                             primary key (user_id, role_id),
                             constraint fk_users_roles_user foreign key (user_id) references users (id),
                             constraint fk_users_roles_role foreign key (role_id) references roles (id)
);
-- rollback DROP TABLE users_roles;

-- changeset pjanik:add-unique-role-name splitStatements:true endDelimiter:;
alter table roles add constraint uq_roles_name unique (name);
-- rollback ALTER TABLE roles DROP CONSTRAINT uq_roles_name;