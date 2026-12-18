# Desafío 2 - Consultas agrupadas

**Desafío Latam** | Estudiante: Juan Pablo Argüello

## Descripción

Desarrollo del segundo desafío del módulo de SQL, utilizando PostgreSQL y pgAdmin 4. El objetivo es analizar las inscripciones a cursos de inglés recibidas a través de la página web y el blog de una institución.

El conjunto de datos contiene 16 registros correspondientes a 8 días.

## Requerimientos

1. Contar la cantidad de registros.
2. Calcular el total de personas inscritas.
3. Obtener los registros de mayor antigüedad mediante una subconsulta.
4. Calcular la cantidad de inscritos por día.
5. Calcular la cantidad de inscritos por fuente.
6. Identificar el día con mayor cantidad de inscritos.
7. Identificar el día con mayor cantidad de inscritos desde el blog.
8. Calcular el promedio diario de inscritos.
9. Identificar los días con más de 50 inscritos en total.
10. Calcular el promedio diario desde el tercer día.

## Tecnologías y conceptos utilizados

- PostgreSQL
- SQL
- pgAdmin 4
- Funciones de agregación: `COUNT`, `SUM`, `MIN` y `AVG`.
- Cláusulas: `WHERE`, `GROUP BY`, `HAVING`, `ORDER BY` y `LIMIT`.
- Subconsultas.

## Archivo del proyecto

- [desafio_02.sql](./desafio_02.sql): creación de la tabla, carga de los 16 registros y resolución de los 10 requerimientos.

Los dos archivos deben estar en la misma carpeta del repositorio para que el enlace anterior funcione.

## Cómo ejecutar el desafío

1. Abrir pgAdmin 4 y conectarse al servidor PostgreSQL.
2. Seleccionar una base de datos de trabajo existente o crear una nueva desde pgAdmin 4.
3. Abrir Query Tool en la base seleccionada y cargar el archivo [desafio_02.sql](./desafio_02.sql).
4. Ejecutar una sola vez la creación de la tabla y la inserción de los registros.
5. Ejecutar cada consulta por separado y verificar sus resultados.

## Resultados principales

| Indicador | Resultado |
| --- | ---: |
| Registros | 16 |
| Total de inscritos | 774 |
| Inscritos desde el blog | 333 |
| Inscritos desde la página web | 441 |
| Día con más inscritos | 08/01/2021 (182) |
| Mayor cantidad de inscritos desde el blog | 08/01/2021 (83) |

## Entrega

La consigna solicita un documento con las capturas de pantalla de los resultados de los 10 requerimientos. Este repositorio complementa esa entrega con el código SQL y su documentación.
