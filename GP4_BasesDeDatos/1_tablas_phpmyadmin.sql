-- Apartado 1: base de datos y las 5 primeras tablas, creadas desde phpMyAdmin (pestaña SQL)

CREATE DATABASE iroom;
USE iroom;

CREATE TABLE categoriaEquipo (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    nombre      VARCHAR(50),
    descripcion VARCHAR(255)
);

CREATE TABLE parametro (
    id            INT AUTO_INCREMENT PRIMARY KEY,
    categoriaEqId INT,
    nombre        VARCHAR(50),
    descripcion   VARCHAR(255),
    periodicidad  INT,
    unidades      VARCHAR(20),
    umbralUp1     INT,
    umbralUp2     INT,
    umbralUp3     INT,
    umbralUp4     INT,
    umbralDown1   INT,
    umbralDown2   INT,
    umbralDown3   INT,
    umbralDown4   INT,
    FOREIGN KEY (categoriaEqId) REFERENCES categoriaEquipo (id)
);

CREATE TABLE concentrador (
    id            INT AUTO_INCREMENT PRIMARY KEY,
    nombre        VARCHAR(50),
    descripcion   VARCHAR(255),
    clave_externa VARCHAR(50),
    gisLatitud    DOUBLE,
    gisLongitud   DOUBLE,
    macAddress    VARCHAR(17),
    numeroSerie   VARCHAR(50),
    categoriaEqId INT,
    ipAddress     VARCHAR(15),
    ipPort        INT,
    accessURL     VARCHAR(255),
    FOREIGN KEY (categoriaEqId) REFERENCES categoriaEquipo (id)
);

CREATE TABLE sensor (
    id             INT AUTO_INCREMENT PRIMARY KEY,
    nombre         VARCHAR(50),
    descripcion    VARCHAR(255),
    clave_externa  VARCHAR(50),
    gisLatitud     DOUBLE,
    gisLongitud    DOUBLE,
    num            INT,
    macAddress     VARCHAR(17),
    numeroSerie    VARCHAR(50),
    concentradorId INT,
    categoriaEqId  INT,
    FOREIGN KEY (concentradorId) REFERENCES concentrador (id),
    FOREIGN KEY (categoriaEqId) REFERENCES categoriaEquipo (id)
);

CREATE TABLE capturaValor (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    valor       INT,
    sensorId    INT,
    fecha       DATETIME,
    parametroId INT,
    FOREIGN KEY (sensorId) REFERENCES sensor (id),
    FOREIGN KEY (parametroId) REFERENCES parametro (id)
);
