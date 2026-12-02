-- Apartado 3.1: insercion escrita a mano en la consola de MySQL
-- (la fila de categoriaEquipo ya se metio desde phpMyAdmin en el apartado 1)
USE iroom;

INSERT INTO concentrador (nombre, descripcion, clave_externa, gisLatitud, gisLongitud, macAddress,
                          numeroSerie, categoriaEqId, ipAddress, ipPort, accessURL)
VALUES ('Concentrador iRoom', 'Recoge los datos de todos los sensores', 'CON-01', 40.5122, -3.3489,
        'AA:BB:CC:00:00:01', 'SN-CON-001', 1, '192.168.1.10', 8080, 'http://192.168.1.10:8080');
