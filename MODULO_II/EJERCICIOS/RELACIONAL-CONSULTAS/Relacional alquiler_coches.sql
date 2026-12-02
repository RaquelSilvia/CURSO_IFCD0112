CREATE TABLE clientes (
    id_cliente int PRIMARY KEY NOT NULL AUTO_INCREMENT,
    dni VARCHAR(9) NOT NULL UNIQUE KEY,
    nombre VARCHAR(45) NOT NULL,
    direccion VARCHAR(70) NOT NULL,
    tlfno VARCHAR(12) NOT NULL
);
CREATE TABLE marcas (
    id_marca int PRIMARY KEY NOT NULL AUTO_INCREMENT,
    marca VARCHAR(45) NOT NULL UNIQUE KEY
);
CREATE TABLE modelos (
    id_modelo int PRIMARY KEY NOT NULL AUTO_INCREMENT,
    modelo VARCHAR(45) NOT NULL,
    fk_marca int NOT NULL,
    CONSTRAINT modelos_marcas FOREIGN KEY (fk_marca)
    REFERENCES marcas (id_marca)
);
CREATE TABLE coches (
    id_coche int PRIMARY KEY NOT NULL AUTO_INCREMENT,
    matricula VARCHAR(10) NOT NULL UNIQUE KEY,
    color VARCHAR(15) NOT NULL,
    precio_alq DECIMAL(10,2) NOT NULL,
    fk_modelo int NOT NULL,
    CONSTRAINT coches_modelos FOREIGN KEY (fk_modelo)
    REFERENCES modelos (id_modelo)
);
CREATE TABLE reservas (
    id_reserva int  PRIMARY KEY NOT NULL AUTO_INCREMENT,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE,
    precio_total DECIMAL(10,2) NOT NULL,
    fk_cliente int NOT NULL,
    CONSTRAINT reservas_clientes FOREIGN KEY (fk_cliente)
    REFERENCES clientes (id_cliente)
);
CREATE  TABLE avales (
	fk_cliente int NOT NULL,
	fk_reserva int NOT NULL,
	porcentaje DECIMAL(5,2) NOT NULL,
	FOREIGN KEY (fk_cliente) REFERENCES clientes (id_cliente),
    FOREIGN KEY (fk_reserva) REFERENCES reservas (id_reserva)
);
CREATE TABLE coches_por_reserva (
	fk_coche int NOT NULL,
    fk_reserva int NOT NULL,
    litros_gasolina decimal(8,2) NOT NULL,
    km_inicio int NOT NULL,
    km_fin int,
    precio decimal(10,2) NOT NULL,
    PRIMARY KEY (fk_coche, fk_reserva),
    FOREIGN KEY (fk_coche) REFERENCES coches (id_coche),
    FOREIGN KEY (fk_reserva) REFERENCES reservas (id_reserva)
);






