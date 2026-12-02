-- Apartado 4: búsquedas
USE iroom;

-- 4.1: valor de cada captura, su fecha, los primeros umbrales Up y Down y el sensor que la hizo
SELECT c.valor, c.fecha, p.umbralUp1, p.umbralDown1, s.nombre AS sensor
FROM capturaValor c
JOIN parametro p ON c.parametroId = p.id
JOIN sensor s ON c.sensorId = s.id;

-- 4.2: lo mismo, pero solo las capturas que generarían alarma (fuera de los umbrales)
SELECT c.valor, c.fecha, p.umbralUp1, p.umbralDown1, s.nombre AS sensor
FROM capturaValor c
JOIN parametro p ON c.parametroId = p.id
JOIN sensor s ON c.sensorId = s.id
WHERE c.valor > p.umbralUp1 OR c.valor < p.umbralDown1;
