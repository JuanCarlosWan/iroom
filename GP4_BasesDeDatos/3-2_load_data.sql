-- Apartado 3.2: tablas sensores2 y sensores3 cargadas desde los ficheros de texto con LOAD DATA
-- Se ejecuta desde la carpeta donde están los ficheros:  mysql --local-infile=1 -u root -p iroom < 3-2_load_data.sql
USE iroom;

CREATE TABLE sensores2 (
    id     INT AUTO_INCREMENT PRIMARY KEY,
    fecha  DATETIME,
    sensor VARCHAR(30),
    valor  INT
);

CREATE TABLE sensores3 (
    id     INT AUTO_INCREMENT PRIMARY KEY,
    fecha  DATETIME,
    sensor VARCHAR(30),
    valor  INT
);

-- v1: todo en una línea, cada dato entre paréntesis: ('fecha','sensor',valor),(...),...
-- Cada "línea" empieza en "(" y acaba en ")"; la coma entre paréntesis se salta sola.
LOAD DATA LOCAL INFILE 'datos_v1.txt' INTO TABLE sensores2
FIELDS TERMINATED BY ',' ENCLOSED BY "'"
LINES STARTING BY '(' TERMINATED BY ')'
(fecha, sensor, valor);

-- v2: un dato por línea: 'fecha','sensor',valor
LOAD DATA LOCAL INFILE 'datos_v2.txt' INTO TABLE sensores3
FIELDS TERMINATED BY ',' ENCLOSED BY "'"
LINES TERMINATED BY '\n'
(fecha, sensor, valor);

SELECT COUNT(*) FROM sensores2;
SELECT COUNT(*) FROM sensores3;
