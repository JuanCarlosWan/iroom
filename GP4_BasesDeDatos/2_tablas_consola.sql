-- Apartado 2: las 3 tablas restantes, desde la consola de MySQL
-- Las claves foráneas se añaden después con ALTER TABLE, como en el enunciado.
USE iroom;

CREATE TABLE capturaImagen (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    imagen      VARCHAR(255),          -- ruta del fichero de la imagen
    tamanoX     INT,
    tamanoY     INT,
    resolucion  INT,
    fecha       DATETIME,
    parametroId INT,
    sensorId    INT                    -- campo que faltaba en la imagen (errata)
);

CREATE TABLE alarma (
    id              INT AUTO_INCREMENT PRIMARY KEY,
    sensorId        INT,
    criticidad      INT,
    tipo            VARCHAR(50),
    texto           VARCHAR(255),
    estado          VARCHAR(20),
    fechaActivacion DATETIME,
    fechaAck        DATETIME,
    fechaCese       DATETIME,
    tipoCese        VARCHAR(50)
);

ALTER TABLE capturaImagen ADD FOREIGN KEY (parametroId) REFERENCES parametro (id);
ALTER TABLE capturaImagen ADD FOREIGN KEY (sensorId) REFERENCES sensor (id);
ALTER TABLE alarma ADD FOREIGN KEY (sensorId) REFERENCES sensor (id);
