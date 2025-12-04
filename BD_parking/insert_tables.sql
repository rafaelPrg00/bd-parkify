INSERT INTO aparcamientos (nombre, direccion) VALUES
('ETSII', 'Av. Reina Mercedes, s/n, 41012 Sevilla'),
('Psicología', 'C. Camilo José Cela, s/n, 41018 Sevilla');

INSERT INTO zonas (aparcamiento_id, nombre, capacidad) VALUES
(1, 'Parking Principal', 50),
(1, 'Parking Sur', 40),
(1, 'Parking Norte', 35);

INSERT INTO usuarios (email, nombre, contrasena) VALUES
('admin@admin.com', 'Administrador', 'admin');

INSERT INTO reservas (usuario_id, zona_id, fecha, hora_inicio, hora_fin)
VALUES
(1, 1, '2025-02-12', '09:00', '11:00'),
(1, 3, '2025-02-13', '15:00', '17:00');
