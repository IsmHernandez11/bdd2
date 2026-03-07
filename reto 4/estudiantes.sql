-- 1. Nombre y cédula de estudiantes
SELECT nombre, cedula
FROM estudiantes;

-- 2. Estudiantes cuya cédula empieza con 17
SELECT nombre
FROM estudiantes
WHERE cedula LIKE '17%';

-- 3. Estudiantes cuyo nombre empieza con A
SELECT nombre
FROM estudiantes
WHERE nombre LIKE 'A%';