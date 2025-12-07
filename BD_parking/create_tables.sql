DROP TABLE IF EXISTS reservas;
DROP TABLE IF EXISTS coches;
DROP TABLE IF EXISTS zonas;
DROP TABLE IF EXISTS aparcamientos;
DROP TABLE IF EXISTS usuarios;


CREATE TABLE aparcamientos (
    aparcamiento_id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL UNIQUE,
    direccion TEXT
);


CREATE TABLE zonas (
    zona_id SERIAL PRIMARY KEY,
    aparcamiento_id INTEGER NOT NULL REFERENCES aparcamientos(aparcamiento_id) ON DELETE CASCADE,
    nombre VARCHAR(100) NOT NULL,
    capacidad INTEGER NOT NULL CHECK (capacidad > 0)
);

CREATE TABLE usuarios (
    usuario_id SERIAL PRIMARY KEY,
    email VARCHAR(255) NOT NULL UNIQUE,
    nombre VARCHAR(255) NOT NULL,
    contrasena VARCHAR(255) NOT NULL
);

CREATE TABLE reservas (
    reserva_id SERIAL PRIMARY KEY,
    usuario_id INTEGER NOT NULL REFERENCES usuarios(usuario_id) ON DELETE CASCADE,
    zona_id INTEGER NOT NULL REFERENCES zonas(zona_id) ON DELETE CASCADE,  
    fecha DATE NOT NULL,
    hora_inicio TIME NOT NULL,
    hora_fin TIME NOT NULL,
	coste FLOAT NOT NULL,
	matricula VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE coches (
	coche_id SERIAL PRIMARY KEY,
	usuario_id INTEGER NOT NULL REFERENCES usuarios(usuario_id) ON DELETE CASCADE,
	matricula VARCHAR(255) NOT NULL DEFAULT 'ABC-1234',
	modelo VARCHAR(255) NOT NULL DEFAULT 'Modelo coche'
)
