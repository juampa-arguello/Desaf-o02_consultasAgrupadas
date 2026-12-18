-- DESAFÍO 2 - CONSULTAS AGRUPADAS
-- Autor: Juan Pablo Argüello

-- Creación de la tabla
CREATE TABLE inscritos (cantidad INT, fecha DATE, fuente VARCHAR);

-- Inserción masiva de registros

INSERT INTO inscritos (cantidad, fecha, fuente)
VALUES (44, '2021-01-01', 'Blog'),(56, '2021-01-01', 'Página'),(39, '2021-01-02', 'Blog'),    (81, '2021-01-02', 'Página'),
    (12, '2021-01-03', 'Blog'),(91, '2021-01-03', 'Página'),(48, '2021-01-04', 'Blog'),
    (45, '2021-01-04', 'Página'),(55, '2021-01-05', 'Blog'),(33, '2021-01-05', 'Página'),
    (18, '2021-01-06', 'Blog'),(12, '2021-01-06', 'Página'),(34, '2021-01-07', 'Blog'),
    (24, '2021-01-07', 'Página'),(83, '2021-01-08', 'Blog'),(99, '2021-01-08', 'Página');


-- 1. ¿Cuántos registros hay?

SELECT COUNT(*) AS total_registros FROM inscritos;

-- 2. ¿Cuántos inscritos hay en total?

SELECT SUM(cantidad) AS total_inscritos FROM inscritos;

-- 3. ¿Cuáles son los registros de mayor antigüedad?

SELECT * FROM inscritos WHERE fecha = (SELECT MIN(fecha) FROM inscritos);

-- 4. ¿Cuántos inscritos hay por día?

SELECT fecha, SUM(cantidad) AS inscritos_por_dia FROM inscritos GROUP BY fecha ORDER BY fecha;

-- 5. ¿Cuántos inscritos hay por fuente?

SELECT fuente, SUM(cantidad) AS inscritos_por_fuente FROM inscritos GROUP BY fuente ORDER BY fuente;

-- 6. ¿Qué día se inscribió la mayor cantidad de personas y cuántas fueron?

SELECT fecha, SUM(cantidad) AS total_inscritos FROM inscritos GROUP BY fecha ORDER BY total_inscritos DESC, fecha ASC LIMIT 1;

-- 7. ¿Qué día se inscribió la mayor cantidad de personas utilizando el blog?

SELECT fecha, cantidad AS inscritos_blog FROM inscritos WHERE fuente = 'Blog' ORDER BY cantidad DESC, fecha ASC LIMIT 1;

-- 8. ¿Cuál es el promedio de inscritos por día?

SELECT fecha, AVG(cantidad) AS inscritos_por_dia FROM inscritos GROUP BY fecha ORDER BY fecha;

-- 9. ¿Qué días se inscribieron más de 50 personas?

SELECT fecha, SUM(cantidad) AS total_inscritos FROM inscritos GROUP BY fecha HAVING SUM(cantidad) > 50 ORDER BY fecha;


-- 10. ¿Cuál es el promedio diario de inscritos considerando desde el tercer día?

SELECT fecha, AVG(cantidad) AS promedio_diario FROM inscritos WHERE fecha >= '2021-01-03' GROUP BY fecha ORDER BY fecha;