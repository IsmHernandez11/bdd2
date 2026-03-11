/* =========================
   VIDEOJUEGOS
   ========================= */

-- 1
SELECT *
FROM videojuegos
WHERE nombre LIKE '%C%' OR valoracion = 7;

-- 2
SELECT *
FROM videojuegos
WHERE codigo BETWEEN 3 AND 7
AND valoracion = 7;

-- 3
SELECT *
FROM videojuegos
WHERE (genero = 'guerra' AND valoracion > 7 AND nombre LIKE 'C%')
OR (valoracion > 8 AND nombre LIKE 'D%');


/* =========================
   TRANSACCIONES
   ========================= */

-- 1
SELECT *
FROM transacciones
WHERE tipo = 'C'
AND numero_cuenta BETWEEN 22001 AND 22004;

-- 2
SELECT *
FROM transacciones
WHERE tipo = 'D'
AND DAY(fecha) = 25
AND MONTH(fecha) = 5
AND numero_cuenta BETWEEN 22007 AND 22010;

-- 3
SELECT *
FROM transacciones
WHERE codigo BETWEEN 1 AND 5
AND numero_cuenta IN (22002,22004)
AND DAY(fecha) IN (26,29)
AND MONTH(fecha) = 5;


/* =========================
   PRODUCTOS
   ========================= */

-- 1
SELECT *
FROM productos
WHERE stock BETWEEN 1 AND 9
AND precio < 10;

-- 2
SELECT nombre, stock
FROM productos
WHERE nombre LIKE '%m%'
OR descripcion LIKE '% %';

-- 3
SELECT nombre
FROM productos
WHERE descripcion IS NULL
OR stock = 0;


/* =========================
   CUENTAS
   ========================= */

-- 1
SELECT numero_cuenta, saldo
FROM cuentas
WHERE saldo > 100
AND saldo < 1000;

-- 2
SELECT *
FROM cuentas
WHERE tipo = 'A'
AND fecha_apertura <= DATE_SUB(CURDATE(), INTERVAL 1 YEAR);

-- 3
SELECT *
FROM cuentas
WHERE saldo = 0
OR cedula_propietario LIKE '%2';


/* =========================
   ESTUDIANTES
   ========================= */

-- 1
SELECT nombre, apellido
FROM estudiantes
WHERE nombre LIKE 'M%'
OR apellido LIKE '%Z';

-- 2
SELECT *
FROM estudiantes
WHERE nombre LIKE '%32%'
OR cedula LIKE '%18%';

-- 3
SELECT CONCAT(nombre,' ',apellido) AS nombre_completo
FROM estudiantes
WHERE cedula LIKE '%06'
OR cedula LIKE '%17';


/* =========================
   REGISTROS_ENTRADAS
   ========================= */

-- 1
SELECT *
FROM registros_entradas
WHERE MONTH(fecha) = 9
OR cedula LIKE '17%';

-- 2
SELECT *
FROM registros_entradas
WHERE MONTH(fecha) = 8
OR (cedula LIKE '17%' AND HOUR(hora) BETWEEN 8 AND 12);

-- 3
SELECT *
FROM registros_entradas
WHERE (cedula LIKE '17%' AND HOUR(hora) BETWEEN 8 AND 12)
OR (MONTH(fecha) = 9 AND cedula LIKE '08%' AND HOUR(hora) BETWEEN 9 AND 13);