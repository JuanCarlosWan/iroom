-- Apartado 3.3: fichero batch con el resto de los datos
-- Se carga con:  mysql -u root -p iroom < 3-3_datos_batch.sql

INSERT INTO parametro (categoriaEqId, nombre, descripcion, periodicidad, unidades,
                       umbralUp1, umbralUp2, umbralUp3, umbralUp4,
                       umbralDown1, umbralDown2, umbralDown3, umbralDown4) VALUES
(1, 'Temperatura', 'Temperatura de la habitación', 60, 'ºC', 30, 35, 40, 45, 15, 10, 5, 0),
(1, 'Humedad',     'Humedad relativa',             60, '%',  60, 70, 80, 90, 25, 20, 15, 10),
(1, 'Luz',         'Nivel de luz',                 60, 'lux', 150, 170, 190, 210, 20, 15, 10, 5),
(1, 'Sonido',      'Nivel de ruido',               60, 'dB', 80, 90, 100, 110, 0, 0, 0, 0),
(1, 'Movimiento',  'Detector de presencia',        10, '-',  1, 1, 1, 1, 0, 0, 0, 0);

INSERT INTO sensor (nombre, descripcion, clave_externa, gisLatitud, gisLongitud, num,
                    macAddress, numeroSerie, concentradorId, categoriaEqId) VALUES
('Temperatura', 'Sensor de temperatura', 'SEN-01', 40.5122, -3.3489, 1, 'AA:BB:CC:00:01:01', 'SN-001', 1, 1),
('Humedad',     'Sensor de humedad',     'SEN-02', 40.5122, -3.3489, 2, 'AA:BB:CC:00:01:02', 'SN-002', 1, 1),
('Luz',         'Sensor de luz',         'SEN-03', 40.5122, -3.3489, 3, 'AA:BB:CC:00:01:03', 'SN-003', 1, 1),
('Sonido',      'Sensor de sonido',      'SEN-04', 40.5122, -3.3489, 4, 'AA:BB:CC:00:01:04', 'SN-004', 1, 1),
('Movimiento',  'Sensor de movimiento',  'SEN-05', 40.5122, -3.3489, 5, 'AA:BB:CC:00:01:05', 'SN-005', 1, 1);

-- Capturas: el sensor N mide el parámetro N
INSERT INTO capturaValor (valor, sensorId, fecha, parametroId) VALUES
(25,  1, '2024-10-06 18:45:21', 1),
(33,  2, '2024-10-06 18:45:22', 2),
(119, 3, '2024-10-06 18:45:23', 3),
(47,  4, '2024-10-06 18:45:24', 4),
(0,   5, '2024-10-06 18:45:25', 5),
(154, 1, '2024-10-07 10:12:00', 1),
(12,  2, '2024-10-07 10:12:05', 2),
(187, 3, '2024-10-08 13:30:00', 3),
(109, 4, '2024-10-08 21:05:10', 4),
(27,  1, '2024-10-09 09:00:00', 1);

INSERT INTO capturaImagen (imagen, tamanoX, tamanoY, resolucion, fecha, parametroId, sensorId) VALUES
('img/captura_luz_001.jpg', 640, 480, 72, '2024-10-08 13:30:00', 3, 3);

INSERT INTO alarma (sensorId, criticidad, tipo, texto, estado, fechaActivacion, fechaAck, fechaCese, tipoCese) VALUES
(1, 4, 'Umbral superior', 'Temperatura por encima de 45 ºC', 'Cerrada',
    '2024-10-07 10:12:00', '2024-10-07 10:15:00', '2024-10-07 10:40:00', 'Manual'),
(3, 2, 'Umbral superior', 'Nivel de luz por encima de 170 lux', 'Activa',
    '2024-10-08 13:30:00', NULL, NULL, NULL);
