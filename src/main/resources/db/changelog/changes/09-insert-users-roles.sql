-- liquibase formatted sql
-- changeset pjanik:insert-users-roles splitStatements:true endDelimiter:;
INSERT INTO users_roles (user_id, role_id)
SELECT u.id, r.id FROM users u, roles r
WHERE u.email = 'random@gmail.com' AND r.name IN ('ADMIN', 'USER');
-- rollback DELETE FROM users_roles WHERE user_id IN (SELECT id FROM users WHERE email = 'random@gmail.com');