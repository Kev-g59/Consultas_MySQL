-- Taller practico consultas SQL - Niveles 3 a 6
-- Base de datos: EmpresaDB

USE EmpresaDB;

-- NIVEL 3. Funciones de agregacion

-- Ejercicio 1
-- salario promedio de todos los empleados
SELECT AVG(Salario) AS salario_promedio
FROM Empleado;

-- Ejercicio 2
-- salario mas alto y salario mas bajo
SELECT MAX(Salario) AS salario_mas_alto, MIN(Salario) AS salario_mas_bajo
FROM Empleado;

-- Ejercicio 3
-- total de empleados registrados
SELECT COUNT(*) AS total_empleados
FROM Empleado;

-- Ejercicio 4
-- suma de todos los salarios
SELECT SUM(Salario) AS total_salarios
FROM Empleado;

-- Ejercicio 5
-- edad promedio de los empleados
SELECT AVG(Edad) AS edad_promedio
FROM Empleado;

-- NIVEL 4. GROUP BY y HAVING

-- Ejercicio 6
-- cuantos empleados hay en cada departamento
SELECT DeptID, COUNT(*) AS cantidad_empleados
FROM Empleado
GROUP BY DeptID;

-- Ejercicio 7
-- salario promedio por departamento
SELECT DeptID, AVG(Salario) AS salario_promedio
FROM Empleado
GROUP BY DeptID;

-- Ejercicio 8
-- departamentos con mas de 3 empleados
SELECT DeptID, COUNT(*) AS cantidad_empleados
FROM Empleado
GROUP BY DeptID
HAVING COUNT(*) > 3;

-- Ejercicio 9
-- departamentos con salario promedio mayor a 4.000.000
SELECT DeptID, AVG(Salario) AS salario_promedio
FROM Empleado
GROUP BY DeptID
HAVING AVG(Salario) > 4000000;

-- Ejercicio 10
-- salario maximo de cada departamento
SELECT DeptID, MAX(Salario) AS salario_maximo
FROM Empleado
GROUP BY DeptID;

-- NIVEL 5. JOIN

-- Ejercicio 11
-- nombre y apellido de cada empleado con el nombre de su departamento
SELECT Empleado.Nombre, Empleado.Apellido, Departamento.NombreDepto
FROM Empleado
INNER JOIN Departamento ON Empleado.DeptID = Departamento.DeptID;

-- Ejercicio 12
-- empleados del departamento de Tecnologia
SELECT Empleado.Nombre, Empleado.Apellido, Departamento.NombreDepto
FROM Empleado
INNER JOIN Departamento ON Empleado.DeptID = Departamento.DeptID
WHERE Departamento.NombreDepto = 'Tecnologia';

-- Ejercicio 13
-- nombre de cada departamento y cuantos empleados tiene
SELECT Departamento.NombreDepto, COUNT(*) AS cantidad_empleados
FROM Departamento
INNER JOIN Empleado ON Departamento.DeptID = Empleado.DeptID
GROUP BY Departamento.NombreDepto;

-- Ejercicio 14
-- empleados que trabajan en el edificio principal
SELECT Empleado.Nombre, Empleado.Apellido, Departamento.NombreDepto, Departamento.Ubicacion
FROM Empleado
INNER JOIN Departamento ON Empleado.DeptID = Departamento.DeptID
WHERE Departamento.Ubicacion LIKE '%Edificio principal%';

-- Ejercicio 15
-- departamento, nombre completo y salario, ordenado por departamento y salario de mayor a menor
SELECT Departamento.NombreDepto, CONCAT(Empleado.Nombre, ' ', Empleado.Apellido) AS nombre_completo, Empleado.Salario
FROM Empleado
INNER JOIN Departamento ON Empleado.DeptID = Departamento.DeptID
ORDER BY Departamento.NombreDepto ASC, Empleado.Salario DESC;

-- NIVEL 6. Subconsultas

-- Ejercicio 16
-- empleados que ganan mas que el promedio de la empresa
SELECT * FROM Empleado
WHERE Salario > (SELECT AVG(Salario) FROM Empleado);

-- Ejercicio 17
-- empleados con el salario mas alto
SELECT * FROM Empleado
WHERE Salario = (SELECT MAX(Salario) FROM Empleado);

-- Ejercicio 18
-- empleados que ganan mas que el promedio de su propio departamento
SELECT * FROM Empleado e
WHERE e.Salario > (SELECT AVG(Salario) FROM Empleado WHERE DeptID = e.DeptID);

-- Ejercicio 19
-- departamento con mas empleados
SELECT DeptID, COUNT(*) AS cantidad_empleados
FROM Empleado
GROUP BY DeptID
HAVING COUNT(*) >= ALL (SELECT COUNT(*) FROM Empleado GROUP BY DeptID);
