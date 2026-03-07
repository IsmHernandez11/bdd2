-- 1. Número de cuenta y saldo
SELECT numero_cuenta, saldo
FROM cuentas;

-- 2. Registros entre hoy y 2 meses antes
SELECT *
FROM cuentas
WHERE fecha BETWEEN CURRENT_DATE - INTERVAL '2 MONTH'
AND CURRENT_DATE;

-- 3. Número de cuenta y saldo desde hoy hasta 2 meses antes
SELECT numero_cuenta, saldo
FROM cuentas
WHERE fecha BETWEEN CURRENT_DATE - INTERVAL '2 MONTH'
AND CURRENT_DATE;