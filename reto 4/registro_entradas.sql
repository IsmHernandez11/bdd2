-- 1. Cédula de empleado, fecha y hora
SELECT cedula_empleado, fecha, hora
FROM registros_entradas;

-- 2. Registros entre 7:00 y 14:00
SELECT *
FROM registros_entradas
WHERE hora BETWEEN '07:00:00' AND '14:00:00';

-- 3. Registros con horas superiores a 8:00
SELECT *
FROM registros_entradas
WHERE hora > '08:00:00';