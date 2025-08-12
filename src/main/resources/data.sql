-- Asegurar que la tabla existe (redundante pero segura)
CREATE TABLE IF NOT EXISTS users (
                                     id BIGSERIAL PRIMARY KEY,
                                     username VARCHAR(255) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    enabled BOOLEAN DEFAULT true
    );

-- Eliminar usuario admin existente (si existe)
DELETE FROM users WHERE username = 'admin';

-- Insertar nuevo usuario admin
INSERT INTO users (username, password, enabled)
VALUES ('admin', '$2a$10$slYQmyNdGzTn7ZLBXBChFOC9f6kFjAqPhccnP6DxlWXx2lPk1C3G6', true);