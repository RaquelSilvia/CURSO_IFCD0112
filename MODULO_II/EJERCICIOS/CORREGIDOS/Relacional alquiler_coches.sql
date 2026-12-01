CREATE TABLE clientes (
    id_cliente int PRIMARY KEY NOT NULL AUTO_INCREMENT,
    dni VARCHAR(9) NOT NULL UNIQUE KEY,
    nombre VARCHAR(45) NOT NULL,
    direccion VARCHAR(70) NOT NULL,
    tlfno VARCHAR(12) NOT NULL
);
CREATE TABLE marcas (
    id_marca int PRIMARY KEY NOT NULL AUTO_INCREMENT,
    marca VARCHAR(45) NOT NULL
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
    fecha_inicio DATETIME NOT NULL,
    fecha_fin DATETIME NOT NULL, 
    precio_total DECIMAL(10,2) NOT NULL,
    fk_clientes int NOT NULL,
    CONSTRAINT reservas_clientes FOREIGN KEY (fk_clientes)
    REFERENCES clientes (id_cliente)
);












