-- 1. Productos que empiezan con Q
SELECT *
FROM productos
WHERE nombre LIKE 'Q';

-- 2. Productos con descripción null
SELECT *
FROM productos
WHERE descripcion IS NULL;

-- 3. Productos con precio entre 2 y 3
SELECT *
FROM productos
WHERE precio BETWEEN 2 AND 3;