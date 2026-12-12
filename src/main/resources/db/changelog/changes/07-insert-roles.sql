-- liquibase formatted sql
-- changeset pj:populate-roles splitStatements:true endDelimiter:;
INSERT INTO roles (is_deleted, name) VALUES (false, 'ADMIN');
INSERT INTO roles (is_deleted, name) VALUES (false, 'USER');
-- rollback DELETE FROM roles WHERE name IN ('ADMIN', 'USER');