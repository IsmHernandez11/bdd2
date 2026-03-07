UPDATE transacciones
SET tipo = 'T'
WHERE monto > 100
AND monto < 500
AND EXTRACT(MONTH FROM fecha) = 9
AND hora BETWEEN '14:00:00' AND '20:00:00';