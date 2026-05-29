-- Crear la tabla de usuarios en el esquema public
CREATE TABLE IF NOT EXISTS usuarios (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100),
    email VARCHAR(100),
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insertar datos de prueba en usuarios
INSERT INTO usuarios (nombre, email, fecha_registro) VALUES
('Thais Brandao', 'thais@example.com', '2026-05-28 10:00:00'),
('Marley Socio', 'marley@example.com', '2026-05-28 11:30:00')
ON CONFLICT DO NOTHING;

-- Crear la tabla de ventas en el esquema public
CREATE TABLE IF NOT EXISTS registro_ventas (
    id_venta SERIAL PRIMARY KEY,
    id_usuario INT,
    total NUMERIC(10, 2),
    fecha_venta TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insertar datos de prueba en ventas
INSERT INTO registro_ventas (id_usuario, total, fecha_venta) VALUES
(1, 150.50, '2026-05-28 12:00:00'),
(2, 320.00, '2026-05-28 12:15:00')
ON CONFLICT DO NOTHING;
